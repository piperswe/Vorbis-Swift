import Foundation
import Ogg
import XCTest
import Vorbis
@_spi(Port) @testable import VorbisDSP

final class MemorySafetyTests: XCTestCase {
    func testSynthesisPreservesPacketHeaderErrorsAndWindowFlags() throws {
        let kernel = Kernel()
        let block = try kernel.allocate(152)
        let packet = try kernel.allocate(48)
        XCTAssertEqual(try kernel.port_vorbis_synthesis(block, packet), -136)

        let dsp = try kernel.allocate(144)
        let backend = try kernel.allocate(88)
        let info = try kernel.allocate(56)
        let setup = try kernel.allocate(56)
        let bytes = try kernel.allocate(1)
        try kernel.store(block + 104, dsp)
        try kernel.store(dsp + 136, backend)
        try kernel.store(dsp + 8, info)
        try kernel.store(info + 48, setup)
        XCTAssertEqual(try kernel.port_vorbis_synthesis(block, packet), -135)

        try kernel.store(packet, bytes)
        try kernel.store(packet + 8, Int64(1))
        try kernel.store(bytes, UInt8(1))
        XCTAssertEqual(try kernel.port_vorbis_synthesis(block, packet), -135)

        try kernel.store(bytes, UInt8(0))
        try kernel.store(backend + 80, Int32(8))
        XCTAssertEqual(try kernel.port_vorbis_synthesis(block, packet), -136)

        try kernel.store(backend + 80, Int32(1))
        XCTAssertEqual(try kernel.port_vorbis_synthesis(block, packet), -136)
        XCTAssertEqual(try kernel.load(block + 76, Int32.self), 0)

        let mode = try kernel.allocate(16)
        try kernel.store(setup + 40, mode)
        try kernel.store(mode, Int32(1))
        try kernel.store(backend + 80, Int32(6))
        try kernel.store(bytes, UInt8(0x80))
        XCTAssertEqual(try kernel.port_vorbis_synthesis(block, packet), -136)
        XCTAssertEqual(try kernel.load(block + 48, Int64.self), 1)
        XCTAssertEqual(try kernel.load(block + 64, Int64.self), -1)
        XCTAssertEqual(try kernel.port_oggpack_look(block + 8, 1), -1)
    }

    func testPCMCountOnlyAndReadKeepTheSameCursor() throws {
        let kernel = Kernel()
        let state = try kernel.allocate(144)
        try kernel.store(state + 36, Int32(16))
        try kernel.store(state + 40, Int32(-1))
        XCTAssertEqual(try kernel.port_vorbis_synthesis_pcmout(state, 0), 0)
        try kernel.store(state + 40, Int32(3))
        XCTAssertEqual(try kernel.port_vorbis_synthesis_pcmout(state, 0), 13)
        XCTAssertEqual(try kernel.port_vorbis_synthesis_read(state, 14), -131)
        XCTAssertEqual(try kernel.load(state + 40, Int32.self), 3)
        XCTAssertEqual(try kernel.port_vorbis_synthesis_read(state, 0), 0)
        XCTAssertEqual(try kernel.port_vorbis_synthesis_read(state, 13), 0)
        XCTAssertEqual(try kernel.port_vorbis_synthesis_pcmout(state, 0), 0)
        XCTAssertEqual(try kernel.port_vorbis_synthesis_read(state, -1), 0)
        XCTAssertEqual(try kernel.port_vorbis_synthesis_pcmout(state, 0), 1)
    }

    func testIntegerPCMOutputReusesStorageAcrossReadsWithoutAliasing() throws {
        let kernel = Kernel()
        let original = try kernel.acquireIntegerPCMOutput(count: 512)
        kernel.releaseIntegerPCMOutput(original)

        let outer = try kernel.acquireIntegerPCMOutput(count: 300)
        XCTAssertEqual(outer.data, original.data)
        try kernel.store(outer.link, Int32(3))
        try kernel.store(outer.data + 299, UInt8(192))
        let inner = try kernel.acquireIntegerPCMOutput(count: 300)
        XCTAssertNotEqual(inner.data, outer.data)
        try kernel.store(inner.link, Int32(4))
        try kernel.store(inner.data + 299, UInt8(10))
        XCTAssertEqual(try kernel.load(outer.link, Int32.self), 3)
        XCTAssertEqual(try kernel.load(outer.data + 299, UInt8.self), 192)
        kernel.releaseIntegerPCMOutput(inner)
        kernel.releaseIntegerPCMOutput(outer)

        let grown = try kernel.acquireIntegerPCMOutput(count: 1024)
        XCTAssertGreaterThanOrEqual(try kernel.bufferSize(grown.data), 1024)
        XCTAssertThrowsError(try kernel.load(inner.data, UInt8.self))
        kernel.releaseIntegerPCMOutput(grown)
    }

    func testDecodedFloorGainRunsMatchLinearInterpolation() {
        let gains = (1...256).map { Float($0) / 256 }
        let start = 3
        for width in [1, 3, 17, 121, 1_024, 32_768] {
            let end = start + width
            let input = (0..<(end + 2)).map { index in
                index.isMultiple(of: 3) ? -Float.zero : Float((index % 37) - 18) / 4
            }
            for (level, target): (Int32, Int32) in [(0, 255), (200, 7), (33, 33), (76, 83), (83, 76), (0, 1)] {
                for stop in [start + width / 2, end] {
                    var output = input
                    FloorPacketLayout.applyGainLine(from: start, to: end, stop: stop, level: level,
                                                    target: target, gains: gains, to: &output)
                    var expected = input
                    for bin in start..<stop {
                        let gainIndex = Int(level + (target - level) * Int32(bin - start) / Int32(width))
                        expected[bin] *= gains[gainIndex]
                    }
                    XCTAssertEqual(output.map(\.bitPattern), expected.map(\.bitPattern))
                }
            }
        }
    }

    func testPackedInverseMDCTPreservesSampleBitsAndAdjacentBytes() throws {
        let kernel = Kernel()
        for size in [64, 1024, 8192] {
            let lookup = try kernel.allocate(32)
            try kernel.port_mdct_init(lookup, Int32(size))
            let plan = try kernel.mdctPlan(lookup)
            let count = size * 4
            let output = try kernel.allocate(Int64(count + 16))
            let sentinel = [UInt8](repeating: 0xa9, count: count + 16)
            let spectrum = (0..<(size / 2)).map { Float(($0 % 101) - 50) / 32 }
            for samples in [spectrum, [Float](repeating: 0, count: size / 2)] {
                let expected = plan.inverse(samples).map(\.bitPattern)
                for offset in [0, 3, 8] {
                    try kernel.write(sentinel, at: output)
                    let address = output + Int64(offset)
                    try kernel.writeInverseMDCT(samples, plan: plan, at: address)
                    XCTAssertEqual(try kernel.floats(at: address, count: size).map(\.bitPattern), expected)
                    XCTAssertEqual(try kernel.bytes(at: output, count: offset), Array(sentinel.prefix(offset)))
                    XCTAssertEqual(try kernel.bytes(at: address + Int64(count), count: 16 - offset),
                                   Array(sentinel.suffix(16 - offset)))
                }
            }
        }
    }

    func testInverseOverlapPreservesBothCentersAndAdjacentBytes() throws {
        let kernel = Kernel()
        for size in [64, 256, 2048] {
            let lookup = try kernel.allocate(32)
            try kernel.port_mdct_init(lookup, Int32(size))
            let plan = try kernel.mdctPlan(lookup)
            let half = size / 2
            let halfBytes = Int64(half * 4)
            let buffer = try kernel.allocate(2 * halfBytes + 16)
            let sentinel = [UInt8](repeating: 0xac, count: Int(2 * halfBytes + 16))
            let coefficients = (0..<half).map { Float(($0 % 101) - 50) / 32 }
            let earlier = (0..<half).map { Float($0 % 13 - 6) / 8 }
            let weights = (0..<half).map { Float($0 + 1) / Float(half + 1) }
            for samples in [coefficients, [Float](repeating: -.zero, count: half)] {
                let pcm = plan.inverse(samples)
                let work = plan.inverseWork(samples)
                let expected = earlier.indices.map { i in
                    (earlier[i] * weights[half - 1 - i] + pcm[i] * weights[i]).bitPattern
                }
                for (old, new) in [(8, 8 + halfBytes), (8 + halfBytes, 8)] {
                    try kernel.write(sentinel, at: buffer)
                    try kernel.writeFloats(earlier, at: buffer + old)
                    try kernel.overlapInverseWork(work, plan: plan, weights: weights,
                                                  previous: buffer + old, next: buffer + new)
                    XCTAssertEqual(try kernel.floats(at: buffer + old, count: half).map(\.bitPattern), expected)
                    XCTAssertEqual(try kernel.floats(at: buffer + new, count: half).map(\.bitPattern),
                                   pcm.suffix(half).map(\.bitPattern))
                    XCTAssertEqual(try kernel.bytes(at: buffer, count: 8), Array(sentinel.prefix(8)))
                    XCTAssertEqual(try kernel.bytes(at: buffer + 2 * halfBytes + 8, count: 8),
                                   Array(sentinel.suffix(8)))
                }
            }
        }
    }

    func testSurroundInversePreservesAliasedPlanesAndAdjacentBytes() throws {
        let kernel = Kernel()
        for size in [256, 2048] {
            let lookup = try kernel.allocate(32)
            try kernel.port_mdct_init(lookup, Int32(size))
            let plan = try kernel.mdctPlan(lookup)
            let half = size / 2
            let planeBytes = Int64(size * 4 + 16)
            let capacity = 6 * planeBytes
            let expected = try kernel.allocate(capacity)
            let selected = try kernel.allocate(capacity)
            let sentinel = [UInt8](repeating: 0xa9, count: Int(capacity))
            let weights = (0..<half).map { Float($0 + 1) / Float(half + 1) }
            let spectra = (0..<6).map { channel in
                (0..<half).map { bin -> Float in
                    if channel == 3 { return -.zero }
                    let value = (channel + 3) * (bin + 7)
                    return Float(value % 101 - 50) / 64
                }
            }
            let work = try XCTUnwrap(plan.checkedSurroundWork(spectra.flatMap { $0 }))
            let scalar = spectra.map { plan.inverseWork($0) }
            var nonfinite = spectra
            nonfinite[0][0] = .infinity
            XCTAssertNil(plan.checkedSurroundWork(nonfinite.flatMap { $0 }))

            for aliases in [false, true] {
                var offsets = (0..<6).map { Int64($0) * planeBytes + 8 }
                if aliases { offsets[5] = offsets[4] }
                for overlap in [false, true] {
                    try kernel.write(sentinel, at: expected)
                    try kernel.write(sentinel, at: selected)
                    let destinations = offsets.map { selected + $0 }
                    if overlap {
                        let next = offsets.map { $0 + Int64(half * 4) }
                        for channel in offsets.indices {
                            try kernel.overlapInverseWork(scalar[channel], plan: plan, weights: weights,
                                                          previous: expected + offsets[channel], next: expected + next[channel])
                        }
                        try kernel.overlapSurroundInverseWork(work, plan: plan, weights: weights,
                                                               previous: destinations, next: next.map { selected + $0 })
                    } else {
                        for channel in offsets.indices {
                            try kernel.writeInverseWork(scalar[channel], plan: plan, at: expected + offsets[channel])
                        }
                        try kernel.writeSurroundInverseWork(work, plan: plan, destinations: destinations)
                    }
                    XCTAssertEqual(try kernel.bytes(at: selected, count: Int(capacity)),
                                   try kernel.bytes(at: expected, count: Int(capacity)))
                }
            }
        }
    }

    func testStereoInverseOverlapMatchesSeparateChannelOverlap() throws {
        let kernel = Kernel()
        for size in [64, 256, 2048] {
            let lookup = try kernel.allocate(32)
            try kernel.port_mdct_init(lookup, Int32(size))
            let plan = try kernel.mdctPlan(lookup)
            let half = size / 2
            let halfBytes = Int64(half * 4)
            let leftBuffer = try kernel.allocate(2 * halfBytes + 16)
            let rightBuffer = try kernel.allocate(2 * halfBytes + 16)
            let sentinel = [UInt8](repeating: 0xac, count: Int(2 * halfBytes + 16))
            let weights = (0..<half).map { Float($0 + 1) / Float(half + 1) }
            let coefficients = (0..<half).map { Float(($0 % 101) - 50) / 32 }
            let earlier = (0..<half).map { Float(($0 % 13) - 6) / 8 }
            let reversed = Array(earlier.reversed())
            let quiet = [Float](repeating: -.zero, count: half)
            for (left, right) in [(coefficients, quiet), (quiet, coefficients)] {
                let work = plan.inverseStereoWork(left, right)
                let leftPCM = plan.inverse(left)
                let rightPCM = plan.inverse(right)
                let expectedLeft = earlier.indices.map { i in
                    (earlier[i] * weights[half - 1 - i] + leftPCM[i] * weights[i]).bitPattern
                }
                let expectedRight = reversed.indices.map { i in
                    (reversed[i] * weights[half - 1 - i] + rightPCM[i] * weights[i]).bitPattern
                }
                for (low, high) in [(8, 8 + halfBytes), (8 + halfBytes, 8)] {
                    try kernel.write(sentinel, at: leftBuffer)
                    try kernel.write(sentinel, at: rightBuffer)
                    let previous = (left: leftBuffer + low, right: rightBuffer + high)
                    let next = (left: leftBuffer + high, right: rightBuffer + low)
                    try kernel.writeFloats(earlier, at: previous.left)
                    try kernel.writeFloats(reversed, at: previous.right)
                    try kernel.overlapStereoInverseWork(work, plan: plan, weights: weights,
                                                        previous: previous, next: next)
                    XCTAssertEqual(try kernel.floats(at: previous.left, count: half).map(\.bitPattern), expectedLeft)
                    XCTAssertEqual(try kernel.floats(at: previous.right, count: half).map(\.bitPattern), expectedRight)
                    XCTAssertEqual(try kernel.floats(at: next.left, count: half).map(\.bitPattern),
                                   leftPCM.suffix(half).map(\.bitPattern))
                    XCTAssertEqual(try kernel.floats(at: next.right, count: half).map(\.bitPattern),
                                   rightPCM.suffix(half).map(\.bitPattern))
                    for buffer in [leftBuffer, rightBuffer] {
                        XCTAssertEqual(try kernel.bytes(at: buffer, count: 8), Array(sentinel.prefix(8)))
                        XCTAssertEqual(try kernel.bytes(at: buffer + 2 * halfBytes + 8, count: 8),
                                       Array(sentinel.suffix(8)))
                    }
                }
            }
        }
    }

    func testPackedIntegersPreserveSliceOffsetsAndAdjacentBytes() throws {
        let kernel = Kernel()
        let buffer = try kernel.allocate(32)
        let values: [Int32] = [12, .min, -1, .max, 6]
        let sentinel = [UInt8](repeating: 0xa9, count: 32)
        for offset in 0..<8 {
            try kernel.write(sentinel, at: buffer)
            let address = buffer + Int64(offset)
            try kernel.writeInt32s(values[1..<4], at: address)
            XCTAssertEqual(try kernel.int32s(at: address, count: 3), Array(values[1..<4]))
            XCTAssertEqual(try kernel.bytes(at: buffer, count: offset), Array(sentinel.prefix(offset)))
            XCTAssertEqual(try kernel.bytes(at: address + 12, count: 20 - offset), Array(sentinel.prefix(20 - offset)))
        }
    }

    func testIntegerPCMMatchesReferenceAcrossRoundingAndClippingBoundaries() throws {
        let kernel = Kernel()
        let boundaries: [Float] = [0, 0.5 / 32768, 1.5 / 32768, 2.5 / 32768,
                                   32767 / 32768, 32767.5 / 32768, 1, 65536]
        var samples = boundaries.flatMap { [$0.nextDown, $0, $0.nextUp, -$0.nextDown, -$0, -$0.nextUp] }
        samples.append(contentsOf: [.nan, .infinity, -.infinity])
        let right = Array(samples.reversed())
        let count = samples.count * 4
        let first = try kernel.allocate(Int64(count + 4))
        let second = try kernel.allocate(Int64(count + 4))
        let output = try kernel.allocate(Int64(count + 8))
        let sentinel = [UInt8](repeating: 0xa9, count: count + 8)
        for offset in [0, 3] {
            try kernel.writeFloats(samples, at: first + Int64(offset))
            try kernel.writeFloats(right, at: second + Int64(offset))
            for bias in [Int32(0), 32768] {
                try kernel.write(sentinel, at: output)
                let destination = output + Int64(offset)
                XCTAssertTrue(try kernel.packStereoPCM16(left: first + Int64(offset), right: second + Int64(offset),
                                                         frames: samples.count, output: destination, signed: bias == 0))
                var expected: [UInt8] = []
                for (l, r) in zip(samples, right) {
                    for sample in [l, r] {
                        let rounded = kernel.referenceRound(Double(sample * 32768))
                        let value = min(32767, max(-32768, rounded)) + bias
                        expected.append(UInt8(truncatingIfNeeded: value))
                        expected.append(UInt8(truncatingIfNeeded: value >> 8))
                    }
                }
                XCTAssertEqual(try kernel.bytes(at: destination, count: count), expected)
                XCTAssertEqual(try kernel.bytes(at: output, count: offset), Array(sentinel.prefix(offset)))
                XCTAssertEqual(try kernel.bytes(at: destination + Int64(count), count: 8 - offset),
                               Array(sentinel.prefix(8 - offset)))
            }
        }
    }

    func testPackedMonoPCMMatchesRoundingWithAlignedAndUnalignedTails() throws {
        let kernel = Kernel()
        let samples: [Float] = [0.5, -1.5 / 32768, .nan, 32767.5 / 32768, -.zero, .infinity, -1]
        let input = try kernel.allocate(32)
        let output = try kernel.allocate(24)
        let sentinel = [UInt8](repeating: 0x39, count: 24)
        for offset in [Int64(0), 3, 4] {
            try kernel.writeFloats(samples, at: input + offset)
            for signed in [true, false] {
                let bias: Int32 = signed ? 0 : 32768
                for frames in [1, 4, 7] {
                    try kernel.write(sentinel, at: output)
                    XCTAssertTrue(try kernel.packMonoPCM16(source: input + offset, frames: frames,
                                                           output: output + offset, signed: signed))
                    var expected = sentinel
                    for index in 0..<frames {
                        let rounded = kernel.referenceRound(Double(samples[index] * 32768))
                        let value = min(32767, max(-32768, rounded)) + bias
                        expected[Int(offset) + index * 2] = UInt8(truncatingIfNeeded: value)
                        expected[Int(offset) + index * 2 + 1] = UInt8(truncatingIfNeeded: value >> 8)
                    }
                    XCTAssertEqual(try kernel.bytes(at: output, count: sentinel.count), expected)
                }
            }
        }
    }

    func testPackedSurroundPCMInterleavesSixChannelsAndPreservesAdjacentBytes() throws {
        let kernel = Kernel()
        let samples: [Float] = [-1, .nan, -0.5 / 32768, 1.5 / 32768, 0.5, 1, .infinity]
        let planes = try (0..<6).map { _ in try kernel.allocate(Int64(samples.count * 4 + 8)) }
        let outputBytes = samples.count * 12
        let output = try kernel.allocate(Int64(outputBytes + 8))
        let sentinel = [UInt8](repeating: 0x39, count: outputBytes + 8)
        for offset in [0, 3] {
            let addresses = planes.map { $0 + Int64(offset) }
            for (channel, address) in addresses.enumerated() {
                let channelSamples = (0..<samples.count).map { samples[($0 + channel) % samples.count] }
                try kernel.writeFloats(channelSamples, at: address)
            }
            for bias in [Int32(0), 32768] {
                try kernel.write(sentinel, at: output)
                let destination = output + Int64(offset)
                XCTAssertTrue(try kernel.packSixChannelPCM16(planes: addresses, frames: samples.count,
                                                            output: destination, signed: bias == 0))
                var expected: [UInt8] = []
                for frame in samples.indices {
                    for channel in addresses.indices {
                        let sample = samples[(frame + channel) % samples.count]
                        let value = min(32767, max(-32768, kernel.referenceRound(Double(sample * 32768)))) + bias
                        expected.append(UInt8(truncatingIfNeeded: value))
                        expected.append(UInt8(truncatingIfNeeded: value >> 8))
                    }
                }
                XCTAssertEqual(try kernel.bytes(at: destination, count: outputBytes), expected)
                XCTAssertEqual(try kernel.bytes(at: output, count: offset), Array(sentinel.prefix(offset)))
                XCTAssertEqual(try kernel.bytes(at: destination + Int64(outputBytes), count: 8 - offset),
                               Array(sentinel.suffix(8 - offset)))
            }
        }
    }

    func testCoupledMagnitudeMatchesReferenceAtSmallRoundingBoundaries() {
        let boundaries: [Float] = [0, -0.0, 0.25, 2.25, 6.25, 12.25]
        let powers = boundaries.flatMap { [$0.nextDown, $0, $0.nextUp] } + [.nan, .infinity, -.infinity]
        for power in powers {
            for negative in [false, true] {
                let magnitude = Double(power).squareRoot().rounded(.toNearestOrEven)
                let expected = Int32(exactly: negative ? -magnitude : magnitude) ?? .min
                XCTAssertEqual(normalizedCouplingValue(power, negative: negative), expected)
            }
        }
    }

    func testEnvelopeBandUpdatePreservesRingOrderAndAdjacentBytes() throws {
        let kernel = Kernel()
        let region = try kernel.allocate(80)
        let sentinel = [UInt8](repeating: 0xa9, count: 80)
        var original = (0..<17).map { Float(($0 * 17) % 31 - 15) / 16 }
        original[0] = .nan
        original[2] = -0.0
        for offset in [0, 3, 4] {
            let filter = region + Int64(offset)
            for cursor in [0, 1, 16] {
                for stretch in [2, 12] {
                    try kernel.write(sentinel, at: region)
                    try kernel.writeFloats(original, at: filter)
                    try kernel.store(filter + 68, Int32(cursor))
                    let previous = (cursor + 16) % 17
                    var index = previous
                    var minimum: Float = 99999
                    var maximum: Float = -99999
                    for _ in 0..<stretch {
                        index = (index + 16) % 17
                        if maximum < original[index] { maximum = original[index] }
                        if minimum > original[index] { minimum = original[index] }
                    }
                    let actual = try kernel.updateEnvelopeBand(filter, amplitude: -0.0, stretch: stretch)
                    var expected = original
                    expected[cursor] = -0.0
                    XCTAssertEqual(actual.previous.bitPattern, original[previous].bitPattern)
                    XCTAssertEqual(actual.minimum.bitPattern, minimum.bitPattern)
                    XCTAssertEqual(actual.maximum.bitPattern, maximum.bitPattern)
                    XCTAssertEqual(try kernel.floats(at: filter, count: 17).map(\.bitPattern), expected.map(\.bitPattern))
                    XCTAssertEqual(try kernel.load(filter + 68, Int32.self), Int32((cursor + 1) % 17))
                    XCTAssertEqual(try kernel.bytes(at: region, count: offset), Array(sentinel.prefix(offset)))
                    XCTAssertEqual(try kernel.bytes(at: filter + 72, count: 8 - offset),
                                   Array(sentinel.suffix(8 - offset)))
                }
            }
        }
    }

    func testLinearPredictionPreservesAliasedCoefficientWrites() throws {
        let kernel = Kernel()
        let coefficientsAndOutput = try kernel.allocate(12)
        let prime = try kernel.allocate(4)
        try kernel.writeFloats([0.5, 0, 0], at: coefficientsAndOutput)
        try kernel.writeFloats([2], at: prime)
        try kernel.port_vorbis_lpc_predict(coefficientsAndOutput, prime, 1, coefficientsAndOutput, 3)
        XCTAssertEqual(try kernel.floats(at: coefficientsAndOutput, count: 3), [-1, -1, -1])
    }

    func testStereoEncoderResidueRangeRoundsUpToCoverBothChannels() throws {
        let kernel = Kernel()
        let mapping = try kernel.allocate(1_160)
        let setup = try kernel.allocate(2_360)
        let residue = try kernel.allocate(32)
        try kernel.store(mapping, Int32(1))
        try kernel.store(mapping + 1_092, Int32(1))
        try kernel.store(setup + 28, Int32(2))
        try kernel.store(setup + 2_092, Int32(2))
        try kernel.store(setup + 2_352, residue)

        for (end, frames): (Int64, Int) in [(63, 32), (64, 32), (65, 33), (127, 64), (128, 64), (129, 64)] {
            try kernel.store(residue + 8, end)
            XCTAssertEqual(try kernel.codedStereoFrames(mapping, setup: setup, count: 64), frames)
        }
        try kernel.store(residue + 8, Int64(64))
        try kernel.store(mapping + 8, Int32(1))
        XCTAssertEqual(try kernel.codedStereoFrames(mapping, setup: setup, count: 64), 64)
        try kernel.store(mapping + 8, Int32(0))
        try kernel.store(setup + 2_092, Int32(1))
        XCTAssertEqual(try kernel.codedStereoFrames(mapping, setup: setup, count: 64), 64)
    }

    func testSparseMappedCodebookPreservesVectorOrderAndPacketPosition() throws {
        let kernel = Kernel()
        let writer = OggBitWriter()
        XCTAssertTrue(writer.write(0x564342, bits: 24))
        XCTAssertTrue(writer.write(2, bits: 16))
        XCTAssertTrue(writer.write(4, bits: 24))
        XCTAssertTrue(writer.write(0, bits: 1))
        XCTAssertTrue(writer.write(1, bits: 1))
        for length in [UInt32(2), 1, 2] {
            XCTAssertTrue(writer.write(1, bits: 1))
            XCTAssertTrue(writer.write(length - 1, bits: 5))
        }
        XCTAssertTrue(writer.write(0, bits: 1))
        XCTAssertTrue(writer.write(2, bits: 4))
        let minimum = UInt32(truncatingIfNeeded: try kernel.port__float32_pack(2))
        let delta = UInt32(truncatingIfNeeded: try kernel.port__float32_pack(1))
        XCTAssertTrue(writer.write(minimum, bits: 32))
        XCTAssertTrue(writer.write(delta, bits: 32))
        XCTAssertTrue(writer.write(3, bits: 4))
        XCTAssertTrue(writer.write(1, bits: 1))
        for quantized in UInt32(1)...8 { XCTAssertTrue(writer.write(quantized, bits: 4)) }
        XCTAssertTrue(writer.write(21, bits: 5))

        let bytes = writer.bytes
        let packet = try kernel.allocate(Int64(bytes.count))
        let reader = try kernel.allocate(40)
        try kernel.write(bytes, at: packet)
        try kernel.port_oggpack_readinit(reader, packet, Int32(bytes.count))
        let definition = try kernel.port_vorbis_staticbook_unpack(reader)
        XCTAssertNotEqual(definition, 0)
        defer { try? kernel.port_vorbis_staticbook_destroy(definition) }
        XCTAssertEqual(try kernel.port_oggpack_read(reader, 5), 21)

        let book = try kernel.allocate(96)
        XCTAssertEqual(try kernel.initializeDecodingCodebook(book, definition), 0)
        defer { try? kernel.port_vorbis_book_clear(book) }
        let indices = try kernel.load(book + 48, Int64.self)
        let lengths = try kernel.load(book + 56, Int64.self)
        let values = try kernel.load(book + 32, Int64.self)
        XCTAssertEqual(try kernel.int32s(at: indices, count: 3), [0, 2, 1])
        XCTAssertEqual(try kernel.bytes(at: lengths, count: 3), [2, 2, 1])
        XCTAssertEqual(try kernel.floats(at: values, count: 6), [3, 7, 7, 15, 5, 11])
    }

    func testPackedSampleReadsPreserveBitsAcrossAlignments() throws {
        let kernel = Kernel()
        let buffer = try kernel.allocate(48)
        let bits: [UInt32] = [0, 0x8000_0000, 0x7f80_0000, 0xff80_0000, 0x7fc0_cdef,
                              0x7f8a_0000, 0xff80_0032, 0x8000_0001, 0x1234_5678]
        let integers = bits.map(Int32.init(bitPattern:))
        for offset: Int64 in [0, 3, 4, 7, 8] {
            let address = buffer + offset
            try kernel.writeInt32s(integers[...], at: address)
            for count in 0...integers.count {
                XCTAssertEqual(try kernel.int32s(at: address, count: count), Array(integers.prefix(count)))
                XCTAssertEqual(try kernel.floats(at: address, count: count).map { $0.bitPattern },
                               Array(bits.prefix(count)))
            }
        }
    }

    func testReadingPackedBytesMatchesAllAlignmentsAndTails() throws {
        let kernel = Kernel()
        let block = try kernel.allocate(96)
        let bytes = (0..<96).map { UInt8(truncatingIfNeeded: $0 * 101 + 11) }
        try kernel.write(bytes, at: block)
        for offset in 0..<16 {
            for count in 0...96 - offset {
                XCTAssertEqual(try kernel.bytes(at: block + Int64(offset), count: count),
                               Array(bytes[offset..<offset + count]))
            }
        }
    }

    func testPacketRecordPreservesMetadataAndPayloadBounds() throws {
        let kernel = Kernel()
        for bytes: [UInt8] in [[], [1, 3, 9, 27, 81, 243, 217, 139, 162]] {
            let payload = try kernel.withPacketRecord(bytes, beginning: 256, end: 512, granule: -1, number: 29) { packet in
                let payload = try kernel.load(packet, Int64.self)
                XCTAssertEqual(try kernel.int64s(at: packet + 8, count: 5), [Int64(bytes.count), 256, 512, -1, 29])
                XCTAssertEqual(try kernel.bufferSize(payload), bytes.count)
                XCTAssertEqual(try kernel.bytes(at: payload, count: bytes.count), bytes)
                return payload
            }
            XCTAssertThrowsError(try kernel.bufferSize(payload))
        }
    }

    func testPacketWordsMatchOggBitReaderAcrossAlignmentAndEndOfInput() throws {
        let kernel = Kernel()
        let allocation = try kernel.allocate(20)
        let packet = (0..<13).map { UInt8(truncatingIfNeeded: $0 * 83 + 19) }

        for offset in [0, 3] {
            let address = allocation + Int64(offset)
            try kernel.write(packet, at: address)
            var reader = try kernel.packetReader(at: address, count: packet.count)
            var reference = OggBitReader(packet)
            for width in [32, 29, 32, 11, 0, 1, 0] {
                XCTAssertEqual(reader.look(bits: width), reference.look(bits: width))
                XCTAssertEqual(reader.read(bits: width), reference.read(bits: width))
                XCTAssertEqual(reader.byteCount, reference.byteCount)
            }
        }
    }

    func testRangesOverflowAndStaleAllocations() throws {
        let kernel = Kernel()
        let left = try kernel.allocate(16)
        let right = try kernel.allocate(16)
        XCTAssertEqual(try kernel.bytes(at: left, count: 16), Array(repeating: 0, count: 16))
        XCTAssertThrowsError(try kernel.load(left + 12, Int64.self))
        XCTAssertThrowsError(try kernel.store(left + 16, UInt8(2)))
        XCTAssertThrowsError(try kernel.load(kernel.displaced(left, -1), UInt8.self))
        XCTAssertThrowsError(try kernel.displaced(left, .max))
        XCTAssertThrowsError(try kernel.allocate(.max))
        XCTAssertThrowsError(try kernel.scaled(.max, 2))
        XCTAssertThrowsError(try kernel.signedDivision(Int32.min, -1, remainder: false))
        XCTAssertThrowsError(try kernel.signedDivision(Int32(1), 0, remainder: true))
        kernel.release(left)
        XCTAssertThrowsError(try kernel.load(left, UInt8.self))
        XCTAssertEqual(try kernel.load(right, UInt8.self), 0)
    }

    func testReusingStoragePreservesLiveRanges() throws {
        let kernel = Kernel()
        let released = try kernel.allocate(1 << 20)
        let live = try kernel.allocate(17)
        let pattern: Int64 = 0x1020304050607080
        try kernel.store(live + 3, pattern)

        kernel.release(released)
        let replacement = try kernel.allocate(8)

        XCTAssertNotEqual(replacement, released)
        XCTAssertThrowsError(try kernel.load(released, UInt8.self))
        XCTAssertEqual(try kernel.load(replacement, Int64.self), 0)
        XCTAssertEqual(try kernel.load(live + 3, Int64.self), pattern)
        kernel.release(released)
        XCTAssertEqual(try kernel.load(replacement, Int64.self), 0)
    }

    func testUnalignedCopiesOverlapInBothDirections() throws {
        let kernel = Kernel()
        let buffer = try kernel.allocate(12)
        try kernel.store(buffer + 3, Int64(bitPattern: 0x1020304050607080))
        XCTAssertEqual(try kernel.load(buffer + 3, Int64.self), 0x1020304050607080)
        let original = Array(UInt8(0)...11)
        try kernel.write(original, at: buffer)
        try kernel.copy(to: buffer + 2, from: buffer, count: 10)
        XCTAssertEqual(try kernel.bytes(at: buffer, count: 12), [0, 1] + Array(original.prefix(10)))
        try kernel.copy(to: buffer, from: buffer + 2, count: 10)
        XCTAssertEqual(try kernel.bytes(at: buffer, count: 10), Array(original.prefix(10)))
    }

    func testAlignedCopiesPreserveOverlappingTail() throws {
        let kernel = Kernel()
        let buffer = try kernel.allocate(32)
        let original = Array(UInt8(0)...31)
        for (source, destination) in [(0, 8), (8, 0)] {
            try kernel.write(original, at: buffer)
            try kernel.copy(to: buffer + Int64(destination), from: buffer + Int64(source), count: 17)
            var expected = original
            expected.replaceSubrange(destination..<destination + 17, with: original[source..<source + 17])
            XCTAssertEqual(try kernel.bytes(at: buffer, count: 32), expected)
        }
    }

    func testPackedFloatsPreserveAdjacentBytes() throws {
        let kernel = Kernel()
        let address = try kernel.allocate(32)
        let sentinel = [UInt8](repeating: 0xac, count: 32)
        let samples = [Float(bitPattern: 0x80000000), 0.25, 12.5, -29]
        for offset in [0, 1, 4, 8] {
            try kernel.write(sentinel, at: address)
            let start = address + Int64(offset)
            try kernel.writeFloats(samples, at: start)
            XCTAssertEqual(try kernel.floats(at: start, count: samples.count).map(\.bitPattern),
                           samples.map(\.bitPattern))
            XCTAssertEqual(try kernel.bytes(at: address, count: offset), Array(sentinel.prefix(offset)))
            let end = offset + samples.count * 4
            XCTAssertEqual(try kernel.bytes(at: address + Int64(end), count: 32 - end),
                           Array(sentinel.suffix(32 - end)))
        }
    }

    func testSynthesisOverlapPreservesAliasingAndAdjacentSamples() throws {
        let kernel = Kernel()
        let block = try kernel.allocate(40)
        let samples: [Float] = [1, -2, 3, 4, -5, 6, -7, 8, 9, 10]
        let weights: [Float] = [0.25, 0.5, 0.75, 1]
        for (previous, current) in [(0, 4), (1, 5), (2, 0), (6, 2)] {
            try kernel.writeFloats(samples, at: block)
            try kernel.applySynthesisOverlap(previous: block + Int64(previous * 4),
                                             current: block + Int64(current * 4), weights: weights)
            var expected = samples
            for i in weights.indices {
                expected[previous + i] = samples[previous + i] * weights[3 - i] + samples[current + i] * weights[i]
            }
            XCTAssertEqual(try kernel.floats(at: block, count: samples.count).map(\.bitPattern),
                           expected.map(\.bitPattern))
        }
    }

    func testInvalidSourceReadLeavesOwnershipWithCaller() {
        for mode in InvalidSource.Mode.allCases {
            let source = InvalidSource(mode: mode)
            XCTAssertThrowsError(try VorbisFile(source: source)) { error in
                XCTAssertEqual(error as? VorbisError, VorbisError(-128))
            }
            XCTAssertEqual(source.closes, 0)
        }
    }

    func testResizingFilterLeavesFramesAvailable() throws {
        let url = try XCTUnwrap(Bundle.module.url(forResource: "stereo", withExtension: "ogg", subdirectory: "Fixtures"))
        let reader = try VorbisFile(path: url.path)
        let control = try VorbisFile(path: url.path)
        let format = VorbisIntegerPCMFormat.sixteenBit(signed: true, bigEndian: false)
        XCTAssertThrowsError(try reader.read(maxBytes: 256, format: format) { _, samples in samples.append(1) }) {
            XCTAssertEqual($0 as? VorbisError, .invalidArgument)
        }
        XCTAssertEqual(try reader.read(maxBytes: 256, format: format)?.bytes,
                       try control.read(maxBytes: 256, format: format)?.bytes)
    }
}

private final class InvalidSource: VorbisByteSource {
    enum Mode: CaseIterable { case negative, tooLarge, resized }

    let mode: Mode
    var closes = 0

    init(mode: Mode) { self.mode = mode }

    func read(into buffer: inout [UInt8]) -> Int {
        switch mode {
        case .negative: return -1
        case .tooLarge: return buffer.count + 1
        case .resized:
            buffer.append(0)
            return 1
        }
    }

    func close() { closes += 1 }
}
