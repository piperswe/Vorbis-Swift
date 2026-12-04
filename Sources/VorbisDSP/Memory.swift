import Foundation

@_spi(Port) public enum KernelFault: Error {
    case invalidAddress, invalidSize, invalidDispatch, invalidReferenceState, readFailure
}

public protocol CodecScalar {
    static var byteWidth: Int { get }
    init(codecBits: UInt64)
    var codecBits: UInt64 { get }
}

extension CodecScalar where Self: FixedWidthInteger {
    public static var byteWidth: Int { bitWidth / 8 }
    public init(codecBits: UInt64) { self.init(truncatingIfNeeded: codecBits) }
    public var codecBits: UInt64 { UInt64(truncatingIfNeeded: self) }
}
extension Int8: CodecScalar {}
extension UInt8: CodecScalar {}
extension Int16: CodecScalar {}
extension Int32: CodecScalar {}
extension Int64: CodecScalar {}
extension Bool: CodecScalar {
    public static var byteWidth: Int { 1 }
    public init(codecBits: UInt64) { self = codecBits & 1 != 0 }
    public var codecBits: UInt64 { self ? 1 : 0 }
}
extension Float: CodecScalar {
    public static var byteWidth: Int { 4 }
    public init(codecBits: UInt64) { self.init(bitPattern: UInt32(truncatingIfNeeded: codecBits)) }
    public var codecBits: UInt64 { UInt64(bitPattern) }
}
extension Double: CodecScalar {
    public static var byteWidth: Int { 8 }
    public init(codecBits: UInt64) { self.init(bitPattern: codecBits) }
    public var codecBits: UInt64 { bitPattern }
}

struct SilentInversePCM {
    let words: [UInt64]
    let overlappedWithSilence: [UInt64]

    init(words: [UInt64]) {
        self.words = words
        let half = words.count / 2
        // Both operands contain signed zeros. An exact sum has a negative
        // sign only if both signs are negative.
        overlappedWithSilence = (0..<half).map { words[$0] & words[half + $0] }
    }
}

private struct RegionStorage: Sendable {
    let count: Int
    var words: [UInt64]

    init(count: Int) {
        self.count = count
        words = .init(repeating: 0, count: count / 8 + (count % 8 == 0 ? 0 : 1))
    }

    init(bytes: [UInt8]) {
        count = bytes.count
        words = packedLittleEndianWords(bytes)
    }

    @inline(__always) private func mask(_ width: Int) -> UInt64 {
        UInt64.max >> ((8 - width) * 8)
    }

    // Callers validate the complete range before accessing the region.
    @inline(__always) func read(at index: Int, width: Int) -> UInt64 {
        let slot = index >> 3
        let lane = index & 7
        let low = words[slot] >> (lane * 8)
        let bits = lane + width <= 8 ? low : low | words[slot + 1] << ((8 - lane) * 8)
        return bits & mask(width)
    }

    @inline(__always) mutating func write(_ bits: UInt64, at index: Int, width: Int) {
        let slot = index >> 3
        let lane = index & 7
        if width == 8 && lane == 0 {
            words[slot] = bits
            return
        }
        let lowMask = mask(width) << (lane * 8)
        words[slot] = (words[slot] & ~lowMask) | ((bits << (lane * 8)) & lowMask)
        if lane + width > 8 {
            let highMask = mask(lane + width - 8)
            words[slot + 1] = (words[slot + 1] & ~highMask) | ((bits >> ((8 - lane) * 8)) & highMask)
        }
    }

    func readSymmetricWindow(at start: Int, weights: [Float]) -> [Float] {
        let count = weights.count * 2
        let begin = start >> 3
        var result = [Float](repeating: 0, count: count)
        for pair in 0..<(weights.count / 2) {
            let first = pair * 2
            let last = count - first - 2
            let leftWord = words[begin + pair]
            let rightWord = words[begin + last / 2]
            let left = SIMD2(Float(bitPattern: UInt32(truncatingIfNeeded: leftWord)),
                             Float(bitPattern: UInt32(leftWord >> 32)))
            let right = SIMD2(Float(bitPattern: UInt32(truncatingIfNeeded: rightWord)),
                              Float(bitPattern: UInt32(rightWord >> 32)))
            let weight = SIMD2(weights[first], weights[first + 1])
            let forward = left * weight
            let backward = right * SIMD2(weight[1], weight[0])
            result[first] = forward[0]
            result[first + 1] = forward[1]
            result[last] = backward[0]
            result[last + 1] = backward[1]
        }
        return result
    }

    func readWords(at start: Int, byteCount: Int) -> [UInt64] {
        let count = byteCount / 8 + (byteCount.isMultiple(of: 8) ? 0 : 1)
        if start.isMultiple(of: 8) {
            let first = start / 8
            return Array(words[first..<first + count])
        }
        return (0..<count).map { index in
            let offset = index * 8
            return read(at: start + offset, width: min(8, byteCount - offset))
        }
    }

    func readBytes(at start: Int, count: Int) -> [UInt8] {
        var bytes = [UInt8](repeating: 0, count: count)
        let wholeBytes = count & ~7
        for offset in stride(from: 0, to: wholeBytes, by: 8) {
            let word = read(at: start + offset, width: 8)
            bytes[offset + 7] = UInt8(truncatingIfNeeded: word >> 56)
            bytes[offset + 6] = UInt8(truncatingIfNeeded: word >> 48)
            bytes[offset + 5] = UInt8(truncatingIfNeeded: word >> 40)
            bytes[offset + 4] = UInt8(truncatingIfNeeded: word >> 32)
            bytes[offset + 3] = UInt8(truncatingIfNeeded: word >> 24)
            bytes[offset + 2] = UInt8(truncatingIfNeeded: word >> 16)
            bytes[offset + 1] = UInt8(truncatingIfNeeded: word >> 8)
            bytes[offset] = UInt8(truncatingIfNeeded: word)
        }
        if wholeBytes < count {
            var word = read(at: start + wholeBytes, width: count - wholeBytes)
            for offset in wholeBytes..<count {
                bytes[offset] = UInt8(truncatingIfNeeded: word)
                word >>= 8
            }
        }
        return bytes
    }
    mutating func writeBytes<C: Collection>(_ bytes: C, at start: Int) where C.Element == UInt8 {
        var word: UInt64 = 0
        var width = 0
        var offset = start
        for byte in bytes {
            word |= UInt64(byte) << (width * 8)
            width += 1
            if width == 8 {
                write(word, at: offset, width: 8)
                offset += 8
                word = 0
                width = 0
            }
        }
        if width > 0 { write(word, at: offset, width: width) }
    }

    mutating func copyBytes(from start: Int, to offset: Int, count: Int) {
        if start == offset { return }
        let backward = offset > start && offset - start < count
        if (start | offset) & 7 == 0 {
            let sourceWord = start >> 3
            let destinationWord = offset >> 3
            let wholeWords = count >> 3
            let tail = count & 7
            if backward {
                if tail > 0 {
                    let index = wholeWords * 8
                    let word = read(at: start + index, width: tail)
                    write(word, at: offset + index, width: tail)
                }
                for index in (0..<wholeWords).reversed() {
                    words[destinationWord + index] = words[sourceWord + index]
                }
            } else {
                for index in 0..<wholeWords {
                    words[destinationWord + index] = words[sourceWord + index]
                }
                if tail > 0 {
                    let index = wholeWords * 8
                    let word = read(at: start + index, width: tail)
                    write(word, at: offset + index, width: tail)
                }
            }
            return
        }

        if backward {
            var remaining = count
            while remaining > 0 {
                let width = min(8, remaining)
                remaining -= width
                let word = read(at: start + remaining, width: width)
                write(word, at: offset + remaining, width: width)
            }
        } else {
            for index in stride(from: 0, to: count, by: 8) {
                let width = min(8, count - index)
                let word = read(at: start + index, width: width)
                write(word, at: offset + index, width: width)
            }
        }
    }

    mutating func updateEnvelopeBand(at start: Int, amplitude: Float, stretch: Int)
        throws -> (previous: Float, minimum: Float, maximum: Float) {
        let ringSize = 17
        let cursor = start + ringSize * 4
        let current = Int(Int32(bitPattern: UInt32(truncatingIfNeeded: read(at: cursor, width: 4))))
        guard (0..<ringSize).contains(current) else { throw KernelFault.invalidReferenceState }
        var index = current == 0 ? ringSize - 1 : current - 1
        let previous = Float(bitPattern: UInt32(truncatingIfNeeded: read(at: start + index * 4, width: 4)))
        var minimum: Float = 99999
        var maximum: Float = -99999
        for _ in 0..<stretch {
            index = index == 0 ? ringSize - 1 : index - 1
            let value = Float(bitPattern: UInt32(truncatingIfNeeded: read(at: start + index * 4, width: 4)))
            if maximum < value { maximum = value }
            if minimum > value { minimum = value }
        }
        write(UInt64(amplitude.bitPattern), at: start + current * 4, width: 4)
        write(UInt64(current == ringSize - 1 ? 0 : current + 1), at: cursor, width: 4)
        return (previous, minimum, maximum)
    }

    // The source and destination ranges must be disjoint and word aligned.
    mutating func overlapFloats(at destination: Int, from source: Int, weights: [Float]) {
        let first = destination >> 3
        let second = source >> 3
        let count = weights.count >> 1
        for i in 0..<count {
            let earlier = words[first + i]
            let later = words[second + i]
            let earlierPair = SIMD2(Float(bitPattern: UInt32(truncatingIfNeeded: earlier)),
                                    Float(bitPattern: UInt32(earlier >> 32)))
            let laterPair = SIMD2(Float(bitPattern: UInt32(truncatingIfNeeded: later)),
                                  Float(bitPattern: UInt32(later >> 32)))
            let low = i * 2
            let high = weights.count - 1 - low
            let result = earlierPair * SIMD2(weights[high], weights[high - 1])
                         + laterPair * SIMD2(weights[low], weights[low + 1])
            words[first + i] = UInt64(result[0].bitPattern) | (UInt64(result[1].bitPattern) << 32)
        }
    }

    @inline(__always)
    private func pcm16(_ sample: UInt32, bias: Int32) -> UInt64 {
        let magnitude = sample & 0x7fff_ffff
        let negative = sample >> 31 != 0
        let result: Int32
        if magnitude >= 0x4780_0000 {
            // A scaled value outside Int32, including NaN, maps to Int32.min.
            result = -32768
        } else if magnitude >= 0x3f80_0000 {
            result = negative ? -32768 : 32767
        } else if magnitude <= 0x3780_0000 {
            result = 0
        } else {
            // Convert the binary32 significand at the Q15 scale. At a tie,
            // adding the low bit of the integral part rounds to even.
            let significand = (magnitude & 0x7f_ffff) | 0x80_0000
            let shift = 135 - Int(magnitude >> 23)
            let whole = significand >> shift
            let halfway: UInt32 = 1 << (shift - 1)
            let adjusted: UInt32 = significand + halfway - 1 + (whole & 1)
            let rounded = Int32(adjusted >> shift)
            result = negative ? -rounded : min(32767, rounded)
        }
        return UInt64(UInt16(truncatingIfNeeded: result + bias))
    }

    @inline(__always)
    private func stereoPCM16Word(_ left: UInt64, _ right: UInt64, bias: Int32) -> UInt64 {
        let signBits: UInt64 = 0x8000_0000_8000_0000
        let clippingLimit: UInt64 = 0x3f7f_fe01_3f7f_fe01
        // Setting each sign bit prevents subtraction from borrowing across the lanes.
        let exceeded = ((left | signBits) &- clippingLimit) | ((right | signBits) &- clippingLimit)
        if exceeded & signBits == 0 {
            let samples = SIMD4(Float(bitPattern: UInt32(truncatingIfNeeded: left)),
                                Float(bitPattern: UInt32(truncatingIfNeeded: right)),
                                Float(bitPattern: UInt32(left >> 32)),
                                Float(bitPattern: UInt32(right >> 32)))
            // The offset has unit spacing throughout the signed 16-bit range.
            // The addition rounds to the nearest integer with ties to even.
            let rounded = samples * 32768 + 12_582_912
            let packed = UInt64(UInt16(truncatingIfNeeded: rounded[0].bitPattern))
                | (UInt64(UInt16(truncatingIfNeeded: rounded[1].bitPattern)) << 16)
                | (UInt64(UInt16(truncatingIfNeeded: rounded[2].bitPattern)) << 32)
                | (UInt64(UInt16(truncatingIfNeeded: rounded[3].bitPattern)) << 48)
            return packed ^ (bias == 0 ? 0 : 0x8000_8000_8000_8000)
        }

        return pcm16(UInt32(truncatingIfNeeded: left), bias: bias)
            | (pcm16(UInt32(truncatingIfNeeded: right), bias: bias) << 16)
            | (pcm16(UInt32(left >> 32), bias: bias) << 32)
            | (pcm16(UInt32(right >> 32), bias: bias) << 48)
    }

    mutating func packStereoPCM16(left: Int, right: Int, frames: Int, destination: Int, bias: Int32) {
        let pairs = frames / 2
        if (left | right | destination) & 7 == 0 {
            let first = left >> 3
            let second = right >> 3
            let output = destination >> 3
            for i in 0..<pairs {
                words[output + i] = stereoPCM16Word(words[first + i], words[second + i], bias: bias)
            }
        } else {
            for i in 0..<pairs {
                let offset = i * 8
                let l = read(at: left + offset, width: 8)
                let r = read(at: right + offset, width: 8)
                write(stereoPCM16Word(l, r, bias: bias), at: destination + offset, width: 8)
            }
        }
        if !frames.isMultiple(of: 2) {
            let offset = pairs * 8
            let l = UInt32(truncatingIfNeeded: read(at: left + offset, width: 4))
            let r = UInt32(truncatingIfNeeded: read(at: right + offset, width: 4))
            write(pcm16(l, bias: bias) | (pcm16(r, bias: bias) << 16), at: destination + offset, width: 4)
        }
    }

    @inline(__always)
    private func sixChannelPCM16Words(_ a: UInt64, _ b: UInt64, _ c: UInt64,
                                      _ d: UInt64, _ e: UInt64, _ f: UInt64,
                                      bias: Int32) -> (UInt64, UInt64, UInt64) {
        // Each pair of channels supplies two frames in its low and high 32 bits.
        let first = stereoPCM16Word(a, b, bias: bias)
        let second = stereoPCM16Word(c, d, bias: bias)
        let third = stereoPCM16Word(e, f, bias: bias)
        let low: UInt64 = 0xffff_ffff
        return ((first & low) | (second << 32),
                (third & low) | (first & ~low),
                (second >> 32) | (third & ~low))
    }

    mutating func packSixChannelPCM16(planes: [Int], frames: Int, destination: Int, bias: Int32) {
        let pairs = frames / 2
        if destination.isMultiple(of: 8), planes.allSatisfy({ $0.isMultiple(of: 8) }) {
            let a = planes[0] >> 3, b = planes[1] >> 3, c = planes[2] >> 3
            let d = planes[3] >> 3, e = planes[4] >> 3, f = planes[5] >> 3
            let start = destination >> 3
            for pair in 0..<pairs {
                let (first, second, third) = sixChannelPCM16Words(words[a + pair], words[b + pair], words[c + pair],
                                                                words[d + pair], words[e + pair], words[f + pair],
                                                                bias: bias)
                let output = start + pair * 3
                words[output] = first
                words[output + 1] = second
                words[output + 2] = third
            }
        } else {
            for pair in 0..<pairs {
                let offset = pair * 8
                let (first, second, third) = sixChannelPCM16Words(
                    read(at: planes[0] + offset, width: 8), read(at: planes[1] + offset, width: 8),
                    read(at: planes[2] + offset, width: 8), read(at: planes[3] + offset, width: 8),
                    read(at: planes[4] + offset, width: 8), read(at: planes[5] + offset, width: 8), bias: bias
                )
                let output = destination + pair * 24
                write(first, at: output, width: 8)
                write(second, at: output + 8, width: 8)
                write(third, at: output + 16, width: 8)
            }
        }
        if !frames.isMultiple(of: 2) {
            for (channel, plane) in planes.enumerated() {
                let sample = UInt32(truncatingIfNeeded: read(at: plane + pairs * 8, width: 4))
                write(pcm16(sample, bias: bias), at: destination + pairs * 24 + channel * 2, width: 2)
            }
        }
    }

    @inline(__always)
    private func monoPCM16Word(_ first: UInt64, _ second: UInt64, bias: Int32) -> UInt64 {
        let interleaved = stereoPCM16Word(first, second, bias: bias)
        // Restore sample order after the two-lane pack.
        return (interleaved & 0xffff_0000_0000_ffff)
            | ((interleaved & 0x0000_0000_ffff_0000) << 16)
            | ((interleaved & 0x0000_ffff_0000_0000) >> 16)
    }

    mutating func packMonoPCM16(source: Int, frames: Int, destination: Int, bias: Int32) {
        let groups = frames / 4
        if (source | destination).isMultiple(of: 8) {
            let input = source >> 3
            let output = destination >> 3
            for group in 0..<groups {
                let first = input + 2 * group
                words[output + group] = monoPCM16Word(words[first], words[first + 1], bias: bias)
            }
        } else {
            for group in 0..<groups {
                let offset = group * 16
                let first = read(at: source + offset, width: 8)
                let second = read(at: source + offset + 8, width: 8)
                write(monoPCM16Word(first, second, bias: bias), at: destination + group * 8, width: 8)
            }
        }
        for frame in groups * 4..<frames {
            let sample = UInt32(truncatingIfNeeded: read(at: source + frame * 4, width: 4))
            write(pcm16(sample, bias: bias), at: destination + frame * 2, width: 2)
        }
    }

    @inline(__always)
    private func pack(_ low: Float, _ high: Float) -> UInt64 {
        UInt64(low.bitPattern) | (UInt64(high.bitPattern) << 32)
    }

    @inline(__always)
    private func blend(_ previous: UInt64, previousWeights: SIMD2<Float>,
                       current: SIMD2<Float>, currentWeights: SIMD2<Float>) -> UInt64 {
        let left = SIMD2(Float(bitPattern: UInt32(truncatingIfNeeded: previous)),
                         Float(bitPattern: UInt32(previous >> 32)))
        let samples = left * previousWeights + current * currentWeights
        return pack(samples.x, samples.y)
    }

    mutating func overlapInverseWork(_ work: [SIMD4<Float>], plan: MDCTPlan, weights: [Float],
                                     previous: Int, next: Int) {
        let quarterWords = plan.size / 8
        let previousWord = previous >> 3
        let nextWord = next >> 3
        for pair in 0..<quarterWords {
            let rotated = plan.rotateOutput(work[pair], at: pair)
            let mirror = quarterWords - 1 - pair
            let forwardIndex = 2 * (quarterWords + pair)
            let mirrorIndex = 2 * mirror
            let forward = SIMD2(weights[forwardIndex], weights[forwardIndex + 1])
            let backward = SIMD2(weights[mirrorIndex], weights[mirrorIndex + 1])
            let first = SIMD2(rotated[3], rotated[1])
            let second = SIMD2(-rotated[1], -rotated[3])
            words[previousWord + mirror] = blend(words[previousWord + mirror], previousWeights: SIMD2(forward.y, forward.x),
                                  current: first, currentWeights: backward)
            words[previousWord + quarterWords + pair] = blend(words[previousWord + quarterWords + pair],
                                               previousWeights: SIMD2(backward.y, backward.x),
                                               current: second, currentWeights: forward)
            words[nextWord + mirror] = pack(-rotated[2], -rotated[0])
            words[nextWord + quarterWords + pair] = pack(-rotated[0], -rotated[2])
        }
    }

    mutating func overlapSilentInversePCM(_ silence: SilentInversePCM, weights: [Float], previous: Int, next: Int) {
        let previousWord = previous / 8
        let nextWord = next / 8
        let halfWords = silence.words.count / 2
        let previousRange = previousWord..<previousWord + halfWords
        let nextSilence = silence.words[halfWords...]
        if words[previousRange] == nextSilence {
            words.replaceSubrange(previousRange, with: silence.overlappedWithSilence)
        } else {
            for pair in 0..<halfWords {
                let word = words[previousWord + pair]
                let earlier = SIMD2(Float(bitPattern: UInt32(truncatingIfNeeded: word)),
                                    Float(bitPattern: UInt32(word >> 32)))
                let sample = silence.words[pair]
                let later = SIMD2(Float(bitPattern: UInt32(truncatingIfNeeded: sample)),
                                  Float(bitPattern: UInt32(sample >> 32)))
                let last = weights.count - 1 - pair * 2
                // The Vorbis window is positive, so it preserves the cached signs of zero.
                let result = earlier * SIMD2(weights[last], weights[last - 1]) + later
                words[previousWord + pair] = pack(result.x, result.y)
            }
        }
        words.replaceSubrange(nextWord..<nextWord + halfWords, with: nextSilence)
    }

    mutating func writeSurroundInverseMDCT(_ work: [SIMD8<Float>], plan: MDCTPlan, offsets: [Int]) {
        let quarter = plan.size / 8
        for pair in 0..<quarter {
            let rotated = plan.rotateSurroundOutput(work, at: pair)
            let mirror = quarter - 1 - pair
            for channel in offsets.indices {
                let base = offsets[channel]
                let a = rotated.first[channel], b = rotated.second[channel]
                let c = rotated.third[channel], d = rotated.fourth[channel]
                words[base + mirror] = pack(d, b)
                words[base + quarter + pair] = pack(-b, -d)
                words[base + 2 * quarter + mirror] = pack(-c, -a)
                words[base + 3 * quarter + pair] = pack(-a, -c)
            }
        }
    }

    mutating func overlapSurroundInverseWork(_ work: [SIMD8<Float>], plan: MDCTPlan, weights: [Float],
                                             previous: [Int], next: [Int]) {
        let quarter = plan.size / 8
        for pair in 0..<quarter {
            let rotated = plan.rotateSurroundOutput(work, at: pair)
            let mirror = quarter - 1 - pair
            let forwardIndex = 2 * (quarter + pair)
            let reverseIndex = 2 * mirror
            let forward = SIMD2(weights[forwardIndex], weights[forwardIndex + 1])
            let reverse = SIMD2(weights[reverseIndex], weights[reverseIndex + 1])
            for channel in previous.indices {
                let first = previous[channel] + mirror
                let second = previous[channel] + quarter + pair
                let a = rotated.first[channel], b = rotated.second[channel]
                let c = rotated.third[channel], d = rotated.fourth[channel]
                words[first] = blend(words[first], previousWeights: SIMD2(forward.y, forward.x),
                                     current: SIMD2(d, b), currentWeights: reverse)
                words[second] = blend(words[second], previousWeights: SIMD2(reverse.y, reverse.x),
                                      current: SIMD2(-b, -d), currentWeights: forward)
                words[next[channel] + mirror] = pack(-c, -a)
                words[next[channel] + quarter + pair] = pack(-a, -c)
            }
        }
    }

    mutating func writeStereoInverseMDCT(_ work: [SIMD2<Float>], plan: MDCTPlan, left: Int, right: Int,
                                        rotated: Bool = false) {
        let leftBase = left >> 3
        let rightBase = right >> 3
        let quarterWords = plan.size / 8
        for pair in 0..<quarterWords {
            let i = 4 * pair
            let a = rotated ? (first: work[i], second: work[i + 1]) :
                plan.inverseStereoRotation(work[i], work[i + 1], at: 2 * pair)
            let b = rotated ? (first: work[i + 2], second: work[i + 3]) :
                plan.inverseStereoRotation(work[i + 2], work[i + 3], at: 2 * pair + 1)
            writeInverseMDCTPair(SIMD2(a.first[0], b.first[0]), SIMD2(a.second[0], b.second[0]),
                                 base: leftBase, pair: pair, quarterWords: quarterWords)
            writeInverseMDCTPair(SIMD2(a.first[1], b.first[1]), SIMD2(a.second[1], b.second[1]),
                                 base: rightBase, pair: pair, quarterWords: quarterWords)
        }
    }

    @inline(__always)
    private mutating func writeInverseMDCTPair(_ first: SIMD2<Float>, _ second: SIMD2<Float>,
                                               base: Int, pair: Int, quarterWords: Int) {
        let mirror = quarterWords - 1 - pair
        // The inverse MDCT produces two mirrored pairs of quarters.
        words[base + mirror] = UInt64(first[1].bitPattern) | UInt64(first[0].bitPattern) << 32
        words[base + quarterWords + pair] = UInt64((-first[0]).bitPattern) | UInt64((-first[1]).bitPattern) << 32
        words[base + 2 * quarterWords + mirror] = UInt64(second[1].bitPattern) | UInt64(second[0].bitPattern) << 32
        words[base + 3 * quarterWords + pair] = UInt64(second[0].bitPattern) | UInt64(second[1].bitPattern) << 32
    }

    mutating func overlapStereoInverseWork(_ work: [SIMD2<Float>], plan: MDCTPlan, weights: [Float],
                                           previous: (Int, Int), next: (Int, Int), rotated: Bool = false) {
        let quarterWords = plan.size / 8
        let leftPrevious = previous.0 >> 3, rightPrevious = previous.1 >> 3
        let leftNext = next.0 >> 3, rightNext = next.1 >> 3
        for pair in 0..<quarterWords {
            let i = pair * 4
            let a = rotated ? (first: work[i], second: work[i + 1]) :
                plan.inverseStereoRotation(work[i], work[i + 1], at: pair * 2)
            let b = rotated ? (first: work[i + 2], second: work[i + 3]) :
                plan.inverseStereoRotation(work[i + 2], work[i + 3], at: pair * 2 + 1)
            let mirror = quarterWords - 1 - pair
            let forwardIndex = (quarterWords + pair) * 2
            let inverseIndex = mirror * 2
            let forward = SIMD2(weights[forwardIndex], weights[forwardIndex + 1])
            let backward = SIMD2(weights[inverseIndex], weights[inverseIndex + 1])
            overlapStereoPair(a, b, channel: 0, previous: leftPrevious, next: leftNext,
                              first: mirror, second: quarterWords + pair, forward: forward, backward: backward)
            overlapStereoPair(a, b, channel: 1, previous: rightPrevious, next: rightNext,
                              first: mirror, second: quarterWords + pair, forward: forward, backward: backward)
        }
    }

    @inline(__always)
    private mutating func overlapStereoPair(
        _ a: (first: SIMD2<Float>, second: SIMD2<Float>), _ b: (first: SIMD2<Float>, second: SIMD2<Float>),
        channel: Int, previous: Int, next: Int, first: Int, second: Int,
        forward: SIMD2<Float>, backward: SIMD2<Float>
    ) {
        let earlier = SIMD2(b.first[channel], a.first[channel])
        let later = SIMD2(-a.first[channel], -b.first[channel])
        words[previous + first] = blend(words[previous + first], previousWeights: SIMD2(forward.y, forward.x),
                                        current: earlier, currentWeights: backward)
        words[previous + second] = blend(words[previous + second], previousWeights: SIMD2(backward.y, backward.x),
                                         current: later, currentWeights: forward)
        words[next + first] = pack(b.second[channel], a.second[channel])
        words[next + second] = pack(a.second[channel], b.second[channel])
    }

    mutating func writeInverseMDCT(_ work: [SIMD4<Float>], plan: MDCTPlan, at start: Int) {
        let base = start >> 3
        let quarterWords = plan.size / 8
        for pair in 0..<quarterWords {
            let rotated = plan.rotateOutput(work[pair], at: pair)
            let first = SIMD2(rotated[1], rotated[3])
            // Scalar negation preserves the sign change for zero.
            let second = SIMD2(-rotated[0], -rotated[2])
            let mirror = quarterWords - 1 - pair
            // The inverse MDCT produces two mirrored pairs of quarters.
            words[base + mirror] = UInt64(first[1].bitPattern) | UInt64(first[0].bitPattern) << 32
            words[base + quarterWords + pair] = UInt64((-first[0]).bitPattern) | UInt64((-first[1]).bitPattern) << 32
            words[base + 2 * quarterWords + mirror] = UInt64(second[1].bitPattern) | UInt64(second[0].bitPattern) << 32
            words[base + 3 * quarterWords + pair] = UInt64(second[0].bitPattern) | UInt64(second[1].bitPattern) << 32
        }
    }

    @inline(__always)
    func read32s<T>(at start: Int, count: Int, zero: T, _ value: (UInt32) -> T) -> [T] {
        var result = [T](repeating: zero, count: count)
        let pairs = count / 2
        for pair in 0..<pairs {
            let word = read(at: start + 8 * pair, width: 8)
            let index = 2 * pair
            result[index + 1] = value(UInt32(truncatingIfNeeded: word >> 32))
            result[index] = value(UInt32(truncatingIfNeeded: word))
        }
        if count % 2 != 0 {
            result[2 * pairs] = value(UInt32(truncatingIfNeeded: read(at: start + 8 * pairs, width: 4)))
        }
        return result
    }

    @inline(__always)
    mutating func write32s<Values: RandomAccessCollection>(_ values: Values, at start: Int,
                                                          _ bitPattern: (Values.Element) -> UInt32)
    where Values.Index == Int {
        guard start & 3 == 0 else {
            for (offset, value) in values.enumerated() {
                write(UInt64(bitPattern(value)), at: start + offset * 4, width: 4)
            }
            return
        }
        var index = values.startIndex
        var word = start >> 3
        if start & 4 != 0 {
            write(UInt64(bitPattern(values[index])), at: start, width: 4)
            index += 1
            word += 1
        }
        while index + 1 < values.endIndex {
            words[word] = UInt64(bitPattern(values[index])) | (UInt64(bitPattern(values[index + 1])) << 32)
            index += 2
            word += 1
        }
        if index < values.endIndex {
            write(UInt64(bitPattern(values[index])), at: word * 8, width: 4)
        }
    }

}

private struct MemoryRegion {
    let id: Int32
    let count: Int
    var wordOffset: Int

    var capacity: Int {
        let used = (count + 7) / 8
        return used >= 2 ? 1 << (Int.bitWidth - (used - 1).leadingZeroBitCount) : used
    }
}

@_spi(Port) public struct IntegerPCMOutputBuffer {
    public let link: Int64
    public var data: Int64 { link + 8 }
    fileprivate let capacity: Int64
}

/// The upper bits identify an owned allocation and the lower bits encode its byte offset.
@_spi(Port) public final class Kernel {
    // Center the byte offset so reference code can form a temporary address
    // before an allocation. Access still requires a nonnegative, live range.
    private static let offsetOrigin: UInt32 = 1 << 31
    static let tableBase: Int64 = (1 << 32) | Int64(offsetOrigin)
    let tableBase = Kernel.tableBase
    private static let tables: RegionStorage? = try? makeTables()
    // Short-lived regions reuse slots. The rest of the ID acts as a
    // generation so a stale address cannot access the new allocation.
    private static let slotCount: Int32 = 1 << 12
    private static let firstOverflowID: Int32 = 1 << 30
    private var slots: [MemoryRegion?] = [nil, nil]
    private var reusableIDs: [Int32] = []
    private var nextOverflowID = firstOverflowID
    private var overflowRegions: [Int32: MemoryRegion] = [:]
    private var allocatedBytes: Int64 = 0
    private var arena = RegionStorage(count: 0)
    private var freedBlocks: [Int: [Int]] = [:]
    private var activeWords = 0
    private var integerPCMOutput: IntegerPCMOutputBuffer?

    var residueEncodingBooks: [Int64: ResidueEncodingBook] = [:]
    var residueForwardPaths: [Int64: ResidueForwardPath] = [:]
    var residueDecodingPlans: [Int64: ResidueDecodingPlan] = [:]
    var noiseMaskPlans: [Int64: NoiseMaskPlan] = [:]
    var envelopeAmplitudePlans: [Int64: EnvelopeAmplitudePlan] = [:]
    var toneMaskPlans: [Int64: ToneMaskPlan] = [:]
    var floorEncoders: [Int64: FloorEncodingPlan] = [:]
    var floorDecoders: [Int64: FloorDecodingPlan] = [:]
    var bundledSynthesisPlans: [BundledSynthesisPlan?] = [nil, nil]
    var synthesisModes: [SynthesisModePlan?] = [nil, nil]
    var floorGains: [Float]?
    var fileSynthesisContext: (block: Int64, previousMode: Int64)?
    var deferredFileSynthesis: DeferredFileSynthesis?
    var pcmWindows: [Int64: [Float]] = [:]
    var fftPlans: [Int: ForwardFFT] = [:]
    var silentStereoAnalysis: [Int: SilentStereoAnalysis] = [:]
    var mdctPlans: [Int: MDCTPlan] = [:]
    var packedStereoInversePlans: [Int: PackedStereoInverse] = [:]
    var silentInverseWork: [Int: [SIMD4<Float>]] = [:]
    private var cachedSilentPCM: [Int: SilentInversePCM] = [:]
    var bitReaders: [Int64: OggReadState] = [:]
    var bitWriters: [Int64: OggWriteState] = [:]
    var syncs: [Int64: OggSyncState] = [:]
    var streams: [Int64: OggStreamState] = [:]
    var sources: [Int64: CodecCallbacks] = [:]
    var filters: [Int64: ([[Float]]) throws -> [[Float]]] = [:]
    var fileError: Int64 = 0
    var failedReads: Set<Int64> = []

    public init() {}

    public func allocate(_ count: Int64) throws -> Int64 {
        // Keep malformed setup packets from requesting unbounded zero-filled allocations.
        let byteLimit: Int64 = 1 << 28
        if count > byteLimit - allocatedBytes, let cached = integerPCMOutput {
            integerPCMOutput = nil
            release(cached.link)
        }
        guard let length = Int(exactly: count), count >= 0, count <= byteLimit - allocatedBytes else {
            throw KernelFault.invalidSize
        }
        let id: Int32
        if let reusableID = reusableIDs.last {
            id = reusableID
            let region = try makeRegion(id: id, count: length)
            reusableIDs.removeLast()
            slots[slotIndex(id)] = region
        } else if slots.count < Int(Self.slotCount) {
            id = Int32(slots.count)
            let region = try makeRegion(id: id, count: length)
            slots.append(region)
        } else {
            guard nextOverflowID < Int32.max else { throw KernelFault.invalidSize }
            id = nextOverflowID
            let region = try makeRegion(id: id, count: length)
            nextOverflowID += 1
            overflowRegions[id] = region
        }
        allocatedBytes += count
        return (Int64(id) << 32) | Int64(Self.offsetOrigin)
    }

    @_spi(Port) public func acquireIntegerPCMOutput(count: Int64) throws -> IntegerPCMOutputBuffer {
        guard count >= 0, count <= Int64.max - 8 else { throw KernelFault.invalidSize }
        if let cached = integerPCMOutput {
            // Take ownership for the duration of the read, including callbacks.
            integerPCMOutput = nil
            if cached.capacity >= count { return cached }
            release(cached.link)
        }
        return IntegerPCMOutputBuffer(link: try allocate(count + 8), capacity: count)
    }

    @_spi(Port) public func releaseIntegerPCMOutput(_ output: IntegerPCMOutputBuffer) {
        if output.capacity <= 8_192, integerPCMOutput == nil {
            integerPCMOutput = output
        } else {
            release(output.link)
        }
    }

    private func makeRegion(id: Int32, count: Int) throws -> MemoryRegion {
        var region = MemoryRegion(id: id, count: count, wordOffset: 0)
        let capacity = region.capacity
        guard capacity > 0 else { return region }
        if let offset = freedBlocks[capacity]?.popLast() {
            region.wordOffset = offset
            arena.words.replaceSubrange(offset..<offset + capacity, with: repeatElement(0, count: capacity))
        } else {
            if arena.words.count + capacity > max(131_072, (activeWords + capacity) * 2) {
                compactArena()
            }
            guard capacity <= (Int.max / 8) - arena.words.count else { throw KernelFault.invalidSize }
            region.wordOffset = arena.words.count
            arena.words.append(contentsOf: repeatElement(0, count: capacity))
        }
        activeWords += capacity
        return region
    }

    private func compactArena() {
        var compacted: [UInt64] = []
        compacted.reserveCapacity(activeWords)
        func move(_ region: MemoryRegion) -> MemoryRegion {
            var result = region
            result.wordOffset = compacted.count
            if region.capacity > 0 {
                compacted.append(contentsOf: arena.words[region.wordOffset..<region.wordOffset + region.capacity])
            }
            return result
        }
        for index in slots.indices {
            if let region = slots[index] { slots[index] = move(region) }
        }
        for (id, region) in overflowRegions {
            overflowRegions[id] = move(region)
        }
        arena.words = compacted
        freedBlocks.removeAll(keepingCapacity: true)
    }

    @inline(__always) private func slotIndex(_ id: Int32) -> Int {
        Int(id & (Self.slotCount - 1))
    }

    @inline(__always) private func lookupRegion(_ id: Int32) -> MemoryRegion? {
        if id >= Self.firstOverflowID { return overflowRegions[id] }
        let index = slotIndex(id)
        guard index < slots.count, let region = slots[index], region.id == id else { return nil }
        return region
    }

    public func release(_ address: Int64) {
        guard address > tableBase, UInt32(truncatingIfNeeded: address) == Self.offsetOrigin else { return }
        let id = Int32(truncatingIfNeeded: address >> 32)
        guard let region = lookupRegion(id) else { return }
        if id >= Self.firstOverflowID {
            overflowRegions.removeValue(forKey: id)
        } else {
            slots[slotIndex(id)] = nil
            let nextID = id + Self.slotCount
            if nextID < Self.firstOverflowID { reusableIDs.append(nextID) }
        }
        allocatedBytes -= Int64(region.count)
        let capacity = region.capacity
        if capacity > 0 {
            activeWords -= capacity
            freedBlocks[capacity, default: []].append(region.wordOffset)
        }
        bitReaders = bitReaders.filter { $0.key >> 32 != address >> 32 }
        // Writer, sync, and stream state have explicit clear calls in the codec.
    }

    @inline(__always) func displaced(_ address: Int64, _ displacement: Int64) throws -> Int64 {
        let low = UInt64(UInt32(truncatingIfNeeded: address))
        let offset = low &+ UInt64(bitPattern: displacement)
        guard address > 0, offset <= UInt64(UInt32.max) else { throw KernelFault.invalidAddress }
        return (address & ~Int64(UInt32.max)) | Int64(offset)
    }

    @inline(__always) func addOffset(_ lhs: Int64, _ rhs: Int64) throws -> Int64 {
        let (result, overflow) = lhs.addingReportingOverflow(rhs)
        guard !overflow else { throw KernelFault.invalidAddress }
        return result
    }

    @inline(__always) func scaled(_ index: Int64, _ scale: Int64) throws -> Int64 {
        let (result, overflow) = index.multipliedReportingOverflow(by: scale)
        guard !overflow else { throw KernelFault.invalidAddress }
        return result
    }

    @inline(__always) private func range(_ address: Int64, count: Int) throws -> (MemoryRegion, Int) {
        let id = Int32(truncatingIfNeeded: address >> 32)
        let region = lookupRegion(id)
        let start = Int(Int32(truncatingIfNeeded: address ^ Int64(Self.offsetOrigin)))
        guard let region, start >= 0, count >= 0, count <= region.count - start else {
            throw KernelFault.invalidAddress
        }
        return (region, start)
    }

    func rangesAreDisjoint(_ first: Int64, _ firstCount: Int64,
                                     _ second: Int64, _ secondCount: Int64) -> Bool {
        if first >> 32 != second >> 32 { return true }
        let a = Int64(UInt32(truncatingIfNeeded: first))
        let b = Int64(UInt32(truncatingIfNeeded: second))
        return a + firstCount <= b || b + secondCount <= a
    }


    @inline(__always) private func position(_ address: Int64, count: Int) throws -> Int {
        let (region, offset) = try range(address, count: count)
        return region.wordOffset * 8 + offset
    }

    @inline(__always) private func tableRange(_ address: Int64, count: Int) throws -> (RegionStorage, Int)? {
        guard address >> 32 == 1 else { return nil }
        let offset = UInt32(truncatingIfNeeded: address)
        guard let tables = Self.tables, offset >= Self.offsetOrigin, count >= 0 else {
            throw KernelFault.invalidAddress
        }
        let start = Int(offset - Self.offsetOrigin)
        guard start <= tables.count, count <= tables.count - start else { throw KernelFault.invalidAddress }
        return (tables, start)
    }

    @inline(__always) public func load<T: CodecScalar>(_ address: Int64, _ type: T.Type) throws -> T {
        let width = T.byteWidth
        guard (1...8).contains(width) else { throw KernelFault.invalidSize }
        if let (tables, start) = try tableRange(address, count: width) {
            return T(codecBits: tables.read(at: start, width: width))
        }
        let start = try position(address, count: width)
        return T(codecBits: arena.read(at: start, width: width))
    }

    @inline(__always) public func store<T: CodecScalar>(_ address: Int64, _ value: T) throws {
        let width = T.byteWidth
        guard (1...8).contains(width) else { throw KernelFault.invalidSize }
        let start = try position(address, count: width)
        arena.write(value.codecBits, at: start, width: width)
    }

    func packetReader(at address: Int64, count: Int) throws -> PacketBitReader {
        if count == 0 { return PacketBitReader(words: [], byteCount: 0) }
        if let (tables, start) = try tableRange(address, count: count) {
            return PacketBitReader(words: tables.readWords(at: start, byteCount: count), byteCount: count)
        }
        let start = try position(address, count: count)
        return PacketBitReader(words: arena.readWords(at: start, byteCount: count), byteCount: count)
    }

    @_spi(Port) public func withPacketRecord<T>(_ bytes: [UInt8], beginning: Int64, end: Int64,
                                                granule: Int64, number: Int64,
                                                _ body: (Int64) throws -> T) throws -> T {
        let byteCount = Int64(bytes.count)
        guard byteCount <= Int64.max - 48 else { throw KernelFault.invalidSize }
        let address = try allocate(48 + byteCount)
        defer { release(address) }
        let payload = address + 48
        try write(bytes, at: payload)
        let word = try position(address, count: 48) >> 3
        arena.words[word] = UInt64(bitPattern: payload)
        arena.words[word + 1] = UInt64(byteCount)
        arena.words[word + 2] = UInt64(bitPattern: beginning)
        arena.words[word + 3] = UInt64(bitPattern: end)
        arena.words[word + 4] = UInt64(bitPattern: granule)
        arena.words[word + 5] = UInt64(bitPattern: number)
        return try body(address)
    }

    public func bytes(at address: Int64, count: Int) throws -> [UInt8] {
        if count == 0 { return [] }
        if let (tables, start) = try tableRange(address, count: count) {
            return tables.readBytes(at: start, count: count)
        }
        let start = try position(address, count: count)
        return arena.readBytes(at: start, count: count)
    }

    public func write<C: Collection>(_ bytes: C, at address: Int64) throws where C.Element == UInt8 {
        guard !bytes.isEmpty else { return }
        let start = try position(address, count: bytes.count)
        arena.writeBytes(bytes, at: start)
    }

    public func floats(at address: Int64, count: Int) throws -> [Float] {
        guard count >= 0, count <= Int.max / 4 else { throw KernelFault.invalidSize }
        if count == 0 { return [] }
        if let (tables, start) = try tableRange(address, count: count * 4) {
            return tables.read32s(at: start, count: count, zero: Float.zero, Float.init(bitPattern:))
        }
        let start = try position(address, count: count * 4)
        return arena.read32s(at: start, count: count, zero: Float.zero, Float.init(bitPattern:))
    }

    func int32s(at address: Int64, count: Int) throws -> [Int32] {
        guard count >= 0, count <= Int.max / 4 else { throw KernelFault.invalidSize }
        if count == 0 { return [] }
        let start = try position(address, count: count * 4)
        return arena.read32s(at: start, count: count, zero: Int32(0), Int32.init(bitPattern:))
    }

    func writeInt32s(_ values: ArraySlice<Int32>, at address: Int64) throws {
        guard values.count <= Int.max / 4 else { throw KernelFault.invalidSize }
        if values.isEmpty { return }
        let start = try position(address, count: values.count * 4)
        arena.write32s(values, at: start, UInt32.init(bitPattern:))
    }

    func bindSynthesisPlaneOffsets(at address: Int64, channels: Int, planeBytes: Int64) throws {
        guard (1...255).contains(channels) else { throw KernelFault.invalidSize }
        let pointerBytes = channels * 8
        let start = try position(address, count: pointerBytes)
        let first = try displaced(address, Int64(pointerBytes))
        _ = try displaced(first, Int64(channels - 1) * planeBytes)
        for channel in 0..<channels {
            let plane = first + Int64(channel) * planeBytes
            arena.write(UInt64(plane), at: start + channel * 8, width: 8)
        }
    }

    func int64s(at address: Int64, count: Int) throws -> [Int64] {
        guard count >= 0, count <= Int.max / 8 else { throw KernelFault.invalidSize }
        if count == 0 { return [] }
        let byteCount = count * 8
        if let (tables, start) = try tableRange(address, count: byteCount) {
            return (0..<count).map { Int64(bitPattern: tables.read(at: start + 8 * $0, width: 8)) }
        }
        let start = try position(address, count: byteCount)
        return (0..<count).map { Int64(bitPattern: arena.read(at: start + 8 * $0, width: 8)) }
    }

    func updateEnvelopeBand(_ filter: Int64, amplitude: Float, stretch: Int)
        throws -> (previous: Float, minimum: Float, maximum: Float) {
        let start = try position(filter, count: 72)
        return try arena.updateEnvelopeBand(at: start, amplitude: amplitude, stretch: stretch)
    }

    func pendingSynthesisSamples(_ state: Int64) throws -> Int32 {
        let start = try position(state, count: 44)
        let returned = Int32(truncatingIfNeeded: arena.read(at: start + 40, width: 4))
        let current = Int32(truncatingIfNeeded: arena.read(at: start + 36, width: 4))
        return returned >= 0 && returned < current ? current - returned : 0
    }

    func consumeSynthesisSamples(_ state: Int64, count: Int32) throws -> Int32 {
        let start = try position(state, count: 44)
        let returned = Int32(truncatingIfNeeded: arena.read(at: start + 40, width: 4)) &+ count
        if count != 0 {
            let current = Int32(truncatingIfNeeded: arena.read(at: start + 36, width: 4))
            if returned > current { return -131 }
        }
        arena.write(UInt64(UInt32(bitPattern: returned)), at: start + 40, width: 4)
        return 0
    }

    func accumulateSynthesisBits(state: Int64, block: Int64) throws {
        let output = try position(state + 104, count: 32)
        let input = try position(block + 152, count: 32)
        if (output | input).isMultiple(of: 8) {
            let outputWord = output >> 3
            let inputWord = input >> 3
            for index in 0..<4 {
                arena.words[outputWord + index] &+= arena.words[inputWord + index]
            }
        } else {
            for offset in stride(from: 0, to: 32, by: 8) {
                let accumulated = arena.read(at: output + offset, width: 8)
                let bits = arena.read(at: input + offset, width: 8)
                arena.write(accumulated &+ bits, at: output + offset, width: 8)
            }
        }
    }

    func applySynthesisOverlap(previous: Int64, current: Int64, weights: [Float]) throws {
        guard !weights.isEmpty else { return }
        if weights.count.isMultiple(of: 2), previous >> 32 != 1, current >> 32 != 1 {
            let count = weights.count * 4
            let destination = try position(previous, count: count)
            let source = try position(current, count: count)
            if (destination | source).isMultiple(of: 8), abs(destination - source) >= count {
                arena.overlapFloats(at: destination, from: source, weights: weights)
                return
            }
        }
        var samples = try floats(at: previous, count: weights.count)
        let next = try floats(at: current, count: weights.count)
        for i in weights.indices {
            samples[i] = samples[i] * weights[weights.count - 1 - i] + next[i] * weights[i]
        }
        try writeFloats(samples, at: previous)
    }

    func readSymmetricWindow(at address: Int64, weights: [Float]) throws -> [Float]? {
        guard (32...4096).contains(weights.count), weights.count.isMultiple(of: 2),
              address >> 32 != 1 else { return nil }
        let start = try position(address, count: weights.count * 8)
        guard start.isMultiple(of: 8) else { return nil }
        return arena.readSymmetricWindow(at: start, weights: weights)
    }

    func packMonoPCM16(source: Int64, frames: Int, output: Int64, signed: Bool) throws -> Bool {
        guard (1...8192).contains(frames), source >> 32 != 1 else { return false }
        let sampleBytes = frames * 4
        let outputBytes = frames * 2
        let destination = try position(output, count: outputBytes)
        let start = try position(source, count: sampleBytes)
        guard start + sampleBytes <= destination || start >= destination + outputBytes else { return false }
        arena.packMonoPCM16(source: start, frames: frames, destination: destination, bias: signed ? 0 : 32768)
        return true
    }

    func packStereoPCM16(left: Int64, right: Int64, frames: Int, output: Int64, signed: Bool) throws -> Bool {
        guard (1...8192).contains(frames), left >> 32 != 1, right >> 32 != 1 else { return false }
        let count = frames * 4
        let destination = try position(output, count: count)
        let first = try position(left, count: count)
        let second = try position(right, count: count)
        guard abs(destination - first) >= count, abs(destination - second) >= count else { return false }
        arena.packStereoPCM16(left: first, right: second, frames: frames, destination: destination,
                             bias: signed ? 0 : 32768)
        return true
    }

    func packSixChannelPCM16(planes: [Int64], frames: Int, output: Int64, signed: Bool) throws -> Bool {
        guard (1...8192).contains(frames), planes.count == 6,
              planes.allSatisfy({ $0 >> 32 != 1 }) else { return false }
        let sampleBytes = frames * 4
        let outputBytes = frames * 12
        let destination = try position(output, count: outputBytes)
        let starts = try planes.map { try position($0, count: sampleBytes) }
        guard starts.allSatisfy({ $0 + sampleBytes <= destination || $0 >= destination + outputBytes }) else {
            return false
        }
        arena.packSixChannelPCM16(planes: starts, frames: frames, destination: destination, bias: signed ? 0 : 32768)
        return true
    }

    func writeStereoInverseWork(_ work: [SIMD2<Float>], plan: MDCTPlan, leftAt: Int64,
                                rightAt: Int64, rotated: Bool = false) throws {
        let (left, right) = try stereoPositions(leftAt: leftAt, rightAt: rightAt, count: plan.size * 4)
        arena.writeStereoInverseMDCT(work, plan: plan, left: left, right: right, rotated: rotated)
    }

    private func stereoPositions(leftAt: Int64, rightAt: Int64, count: Int) throws -> (Int, Int) {
        let left = try position(leftAt, count: count)
        let right = try position(rightAt, count: count)
        guard (left | right).isMultiple(of: 8), abs(left - right) >= count else {
            throw KernelFault.invalidAddress
        }
        return (left, right)
    }

    func overlapStereoInverseWork(_ work: [SIMD2<Float>], plan: MDCTPlan, weights: [Float],
                                  previous: (left: Int64, right: Int64), next: (left: Int64, right: Int64),
                                  rotated: Bool = false) throws {
        let (first, second) = try stereoOverlapPositions(previous: previous, next: next, count: plan.size * 2)
        arena.overlapStereoInverseWork(work, plan: plan, weights: weights, previous: first, next: second, rotated: rotated)
    }

    private func stereoOverlapPositions(previous: (left: Int64, right: Int64),
                                        next: (left: Int64, right: Int64), count: Int) throws
        -> ((Int, Int), (Int, Int)) {
        let first = (try position(previous.left, count: count), try position(previous.right, count: count))
        let second = (try position(next.left, count: count), try position(next.right, count: count))
        guard (first.0 | first.1 | second.0 | second.1).isMultiple(of: 8),
              abs(first.0 - first.1) >= count, abs(second.0 - second.1) >= count,
              abs(first.0 - second.0) >= count, abs(first.0 - second.1) >= count,
              abs(first.1 - second.0) >= count, abs(first.1 - second.1) >= count else {
            throw KernelFault.invalidAddress
        }
        return (first, second)
    }

    private func surroundWordOffsets(_ addresses: [Int64], byteCount: Int) throws -> [Int]? {
        let positions = try addresses.map { try position($0, count: byteCount) }
        guard positions.allSatisfy({ $0.isMultiple(of: 8) }) else { return nil }
        let sorted = positions.sorted()
        guard zip(sorted, sorted.dropFirst()).allSatisfy({ $1 - $0 >= byteCount }) else { return nil }
        return positions.map { $0 / 8 }
    }

    func writeSurroundInverseWork(_ work: [SIMD8<Float>], plan: MDCTPlan, destinations: [Int64]) throws {
        if let offsets = try? surroundWordOffsets(destinations, byteCount: plan.size * 4) {
            arena.writeSurroundInverseMDCT(work, plan: plan, offsets: offsets)
            return
        }
        for channel in destinations.indices {
            try writeInverseWork(plan.unpackSurroundWork(work, channel: channel),
                                 plan: plan, at: destinations[channel])
        }
    }

    func overlapSurroundInverseWork(_ work: [SIMD8<Float>], plan: MDCTPlan, weights: [Float],
                                    previous: [Int64], next: [Int64]) throws {
        if let offsets = try? surroundWordOffsets(previous + next, byteCount: plan.size * 2) {
            arena.overlapSurroundInverseWork(work, plan: plan, weights: weights,
                                             previous: Array(offsets.prefix(previous.count)),
                                             next: Array(offsets.suffix(next.count)))
            return
        }
        for channel in previous.indices {
            try overlapInverseWork(plan.unpackSurroundWork(work, channel: channel), plan: plan, weights: weights,
                                   previous: previous[channel], next: next[channel])
        }
    }

    func writeInverseWork(_ work: [SIMD4<Float>], plan: MDCTPlan, at address: Int64) throws {
        let start = try position(address, count: plan.size * 4)
        guard start.isMultiple(of: 8) else { throw KernelFault.invalidAddress }
        arena.writeInverseMDCT(work, plan: plan, at: start)
    }

    func silentInversePCM(for plan: MDCTPlan) -> SilentInversePCM {
        if let cached = cachedSilentPCM[plan.size] { return cached }
        // Preserve the signed zeros produced by the ordinary inverse transform.
        let samples = plan.inverse([Float](repeating: 0, count: plan.size / 2))
        let words = stride(from: 0, to: samples.count, by: 2).map { index in
            UInt64(samples[index].bitPattern) | (UInt64(samples[index + 1].bitPattern) << 32)
        }
        let silence = SilentInversePCM(words: words)
        cachedSilentPCM[plan.size] = silence
        return silence
    }

    func writeSilentInversePCM(_ silence: SilentInversePCM, at address: Int64) throws {
        let words = silence.words
        let start = try position(address, count: words.count * 8)
        guard start.isMultiple(of: 8) else {
            for (index, word) in words.enumerated() { arena.write(word, at: start + index * 8, width: 8) }
            return
        }
        let first = start / 8
        arena.words.replaceSubrange(first..<first + words.count, with: words)
    }

    func writeSilentStereoPCM(_ silence: SilentInversePCM, leftAt: Int64, rightAt: Int64) throws {
        let words = silence.words
        let (left, right) = try stereoPositions(leftAt: leftAt, rightAt: rightAt, count: words.count * 8)
        let leftWord = left / 8
        let rightWord = right / 8
        arena.words.replaceSubrange(leftWord..<leftWord + words.count, with: words)
        arena.words.replaceSubrange(rightWord..<rightWord + words.count, with: words)
    }

    func overlapSilentStereoPCM(_ silence: SilentInversePCM, weights: [Float],
                                previous: (left: Int64, right: Int64), next: (left: Int64, right: Int64)) throws {
        guard silence.words.count == weights.count else { throw KernelFault.invalidSize }
        let (first, second) = try stereoOverlapPositions(previous: previous, next: next, count: weights.count * 4)
        arena.overlapSilentInversePCM(silence, weights: weights, previous: first.0, next: second.0)
        arena.overlapSilentInversePCM(silence, weights: weights, previous: first.1, next: second.1)
    }

    func overlapSilentInversePCM(_ silence: SilentInversePCM, weights: [Float], previous: Int64, next: Int64) throws {
        guard silence.words.count == weights.count else { throw KernelFault.invalidSize }
        let byteCount = weights.count * 4
        let first = try position(previous, count: byteCount)
        let second = try position(next, count: byteCount)
        guard (first | second).isMultiple(of: 8), abs(first - second) >= byteCount else {
            throw KernelFault.invalidAddress
        }
        arena.overlapSilentInversePCM(silence, weights: weights, previous: first, next: second)
    }

    func overlapInverseWork(_ work: [SIMD4<Float>], plan: MDCTPlan, weights: [Float],
                            previous: Int64, next: Int64) throws {
        let byteCount = plan.size * 2
        let first = try position(previous, count: byteCount)
        let second = try position(next, count: byteCount)
        guard (first | second).isMultiple(of: 8), abs(first - second) >= byteCount else {
            throw KernelFault.invalidAddress
        }
        arena.overlapInverseWork(work, plan: plan, weights: weights, previous: first, next: second)
    }

    func writeInverseMDCT(_ samples: [Float], plan: MDCTPlan, at address: Int64) throws {
        let start = try position(address, count: plan.size * 4)
        if start & 7 == 0 {
            arena.writeInverseMDCT(plan.inverseWork(samples), plan: plan, at: start)
        } else {
            try writeFloats(plan.inverse(samples), at: address)
        }
    }

    public func writeFloats(_ samples: [Float], at address: Int64) throws {
        guard samples.count <= Int.max / 4 else { throw KernelFault.invalidSize }
        if samples.isEmpty { return }
        let start = try position(address, count: samples.count * 4)
        arena.write32s(samples, at: start) { $0.bitPattern }
    }

    func fill(at address: Int64, count: Int, with byte: UInt8) throws {
        if count == 0 { return }
        let start = try position(address, count: count)
        let bits = UInt64(byte) * 0x0101010101010101
        for offset in stride(from: 0, to: count, by: 8) {
            arena.write(bits, at: start + offset, width: min(8, count - offset))
        }
    }

    func copy(to destination: Int64, from source: Int64, count: Int) throws {
        if count == 0 { return }
        let offset = try position(destination, count: count)
        if let (tables, start) = try tableRange(source, count: count) {
            for index in stride(from: 0, to: count, by: 8) {
                let width = min(8, count - index)
                let bits = tables.read(at: start + index, width: width)
                arena.write(bits, at: offset + index, width: width)
            }
            return
        }
        let start = try position(source, count: count)
        arena.copyBytes(from: start, to: offset, count: count)
    }

    public func bufferSize(_ address: Int64) throws -> Int {
        if let (tables, start) = try tableRange(address, count: 0) {
            return tables.count - start
        }
        let (region, start) = try range(address, count: 0)
        return region.count - start
    }

    public func stringBytes(at address: Int64) throws -> [UInt8] {
        if let (tables, start) = try tableRange(address, count: 1) {
            return try stringBytes(start..<tables.count, read: tables.read)
        }
        let (region, start) = try range(address, count: 1)
        let offset = region.wordOffset * 8
        return try stringBytes(offset + start..<offset + region.count, read: arena.read)
    }

    private func stringBytes(_ offsets: Range<Int>, read: (Int, Int) -> UInt64) throws -> [UInt8] {
        var bytes: [UInt8] = []
        for offset in offsets {
            let byte = UInt8(truncatingIfNeeded: read(offset, 1))
            if byte == 0 { return bytes }
            bytes.append(byte)
        }
        throw KernelFault.invalidAddress
    }

    private static func makeTables() throws -> RegionStorage {
        func resource(_ name: String) throws -> Data {
            guard let url = Bundle.module.url(forResource: name, withExtension: "bin", subdirectory: "Tables") else {
                throw KernelFault.invalidReferenceState
            }
            return try Data(contentsOf: url)
        }
        let setup = try resource("Setup")
        var result = RegionStorage(bytes: Array(setup))
        let relocations = Array(try resource("Relocations"))
        guard relocations.count % 8 == 0 else { throw KernelFault.invalidReferenceState }
        func word(at offset: Int) -> UInt32 {
            (0..<4).reduce(0) { $0 | UInt32(relocations[offset + $1]) << ($1 * 8) }
        }
        for offset in stride(from: 0, to: relocations.count, by: 8) {
            guard let slot = Int(exactly: word(at: offset)), slot <= setup.count - 8,
                  let target = Int(exactly: word(at: offset + 4)), target < setup.count else {
                throw KernelFault.invalidReferenceState
            }
            result.write(UInt64(tableBase) + UInt64(target), at: slot, width: 8)
        }
        for (slot, function) in functionRelocations {
            guard slot >= 0, slot <= setup.count - 8 else { throw KernelFault.invalidReferenceState }
            result.write(UInt64(bitPattern: function), at: slot, width: 8)
        }
        return result
    }
}
