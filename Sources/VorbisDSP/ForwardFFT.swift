// Adapted from the power-of-two forward transform in Xiph.Org libvorbis 1.3.7
// lib/smallft.c. See LICENSE.

private protocol FFTSample {
    static var fftZero: Self { get }
    static func negating(_ sample: Self) -> Self
    static func + (_ lhs: Self, _ rhs: Self) -> Self
    static func - (_ lhs: Self, _ rhs: Self) -> Self
    static func * (_ lhs: Float, _ rhs: Self) -> Self
}

extension Float: FFTSample {
    fileprivate static var fftZero: Float { 0 }
    fileprivate static func negating(_ sample: Float) -> Float { -sample }
}

extension SIMD2: FFTSample where Scalar == Float {
    fileprivate static var fftZero: Self { Self(repeating: 0) }
    fileprivate static func negating(_ sample: Self) -> Self { Self(-sample.x, -sample.y) }
}

struct ForwardFFT {
    let size: Int
    let trig: [Float]

    func transform(_ input: consuming [Float]) -> [Float] {
        transform(consume input, isFinite: { $0.isFinite })
    }

    func transformPaired(_ input: consuming [SIMD2<Float>]) -> [SIMD2<Float>] {
        transform(consume input, isFinite: { $0.x.isFinite && $0.y.isFinite })
    }

    @inline(__always)
    private func transform<Sample: FFTSample>(_ input: consuming [Sample],
                                               isFinite: (Sample) -> Bool) -> [Sample] {
        // Fixed radix schedules let the compiler specialize the common block sizes.
        if size == 256, input.allSatisfy(isFinite) { return transform256(consume input) }
        if size == 2048, input.allSatisfy(isFinite) { return transform2048(consume input) }
        var source = consume input
        var destination = [Sample](repeating: Sample.fftZero, count: size)
        var groups = size
        var twiddle = size - 1
        while groups > 1 {
            let width = size / groups
            if groups == 2 {
                groups /= 2
                twiddle -= width
                regularRadix2(source, into: &destination, width: width, groups: groups, twiddle: twiddle)
            } else {
                groups /= 4
                twiddle -= 3 * width
                regularRadix4(source, into: &destination, width: width, groups: groups, twiddle: twiddle)
            }
            swap(&source, &destination)
        }
        return source
    }

    private func transform256<Sample: FFTSample>(_ input: consuming [Sample]) -> [Sample] {
        var source = consume input
        var destination = [Sample](repeating: Sample.fftZero, count: 256)
        radix4(source, into: &destination, width: 1, groups: 64, twiddle: 252)
        swap(&source, &destination)
        radix4(source, into: &destination, width: 4, groups: 16, twiddle: 240)
        swap(&source, &destination)
        radix4(source, into: &destination, width: 16, groups: 4, twiddle: 192)
        swap(&source, &destination)
        radix4(source, into: &destination, width: 64, groups: 1, twiddle: 0)
        swap(&source, &destination)
        return source
    }

    private func transform2048<Sample: FFTSample>(_ input: consuming [Sample]) -> [Sample] {
        var source = consume input
        var destination = [Sample](repeating: Sample.fftZero, count: 2048)
        radix4(source, into: &destination, width: 1, groups: 512, twiddle: 2044)
        swap(&source, &destination)
        radix4(source, into: &destination, width: 4, groups: 128, twiddle: 2032)
        swap(&source, &destination)
        radix4(source, into: &destination, width: 16, groups: 32, twiddle: 1984)
        swap(&source, &destination)
        radix4(source, into: &destination, width: 64, groups: 8, twiddle: 1792)
        swap(&source, &destination)
        radix4(source, into: &destination, width: 256, groups: 2, twiddle: 1024)
        swap(&source, &destination)
        radix2(source, into: &destination, width: 1024, groups: 1, twiddle: 0)
        swap(&source, &destination)
        return source
    }

    // Keep the general radix arithmetic behind one call boundary.
    @inline(never)
    private func regularRadix2<Sample: FFTSample>(_ source: [Sample], into output: inout [Sample], width: Int, groups: Int, twiddle: Int) {
        radix2(source, into: &output, width: width, groups: groups, twiddle: twiddle)
    }

    @inline(never)
    private func regularRadix4<Sample: FFTSample>(_ source: [Sample], into output: inout [Sample], width: Int, groups: Int, twiddle: Int) {
        radix4(source, into: &output, width: width, groups: groups, twiddle: twiddle)
    }

    @inline(__always)
    private func radix2<Sample: FFTSample>(_ source: [Sample], into output: inout [Sample], width: Int, groups: Int, twiddle: Int) {
        let half = width * groups
        for group in 0..<groups {
            let start = group * width
            let out = start * 2
            output[out] = source[start] + source[start + half]
            output[out + 2 * width - 1] = source[start] - source[start + half]
            if width < 2 { continue }

            for i in stride(from: 2, to: width, by: 2) {
                let a = start + i
                let b = a + half
                let low = out + i
                let high = out + 2 * width - i
                let cosine = trig[twiddle + i - 2]
                let sine = trig[twiddle + i - 1]
                let real = cosine * source[b - 1] + sine * source[b]
                let imag = cosine * source[b] - sine * source[b - 1]
                output[low] = source[a] + imag
                output[high] = imag - source[a]
                output[low - 1] = source[a - 1] + real
                output[high - 1] = source[a - 1] - real
            }
            output[out + width] = Sample.negating(source[start + half + width - 1])
            output[out + width - 1] = source[start + width - 1]
        }
    }

    @inline(__always)
    private func radix4<Sample: FFTSample>(_ source: [Sample], into output: inout [Sample], width: Int, groups: Int, twiddle: Int) {
        let quarter = width * groups
        let sqrtHalf: Float = 0.70710678118654752
        for group in 0..<groups {
            let start = group * width
            let out = start * 4
            let a = source[start]
            let b = source[start + quarter]
            let c = source[start + 2 * quarter]
            let d = source[start + 3 * quarter]
            let odd = b + d
            let even = a + c
            output[out] = odd + even
            output[out + 4 * width - 1] = even - odd
            output[out + 2 * width - 1] = a - c
            output[out + 2 * width] = d - b
            if width < 2 { continue }

            for i in stride(from: 2, to: width, by: 2) {
                let a = start + i
                let b = a + quarter
                let c = b + quarter
                let d = c + quarter
                let t = twiddle + i - 2
                let cosB = trig[t]
                let sinB = trig[t + 1]
                let cosC = trig[t + width]
                let sinC = trig[t + width + 1]
                let cosD = trig[t + 2 * width]
                let sinD = trig[t + 2 * width + 1]
                let realB = cosB * source[b - 1] + sinB * source[b]
                let imagB = cosB * source[b] - sinB * source[b - 1]
                let realC = cosC * source[c - 1] + sinC * source[c]
                let imagC = cosC * source[c] - sinC * source[c - 1]
                let realD = cosD * source[d - 1] + sinD * source[d]
                let imagD = cosD * source[d] - sinD * source[d - 1]

                let realOdd = realB + realD
                let realOddDifference = realD - realB
                let imagOdd = imagB + imagD
                let imagOddDifference = imagB - imagD
                let realEven = source[a - 1] + realC
                let realEvenDifference = source[a - 1] - realC
                let imagEven = source[a] + imagC
                let imagEvenDifference = source[a] - imagC

                let low = out + i
                let high = out + 2 * width - i
                output[low - 1] = realOdd + realEven
                output[low] = imagOdd + imagEven
                output[high - 1] = realEvenDifference - imagOddDifference
                output[high] = realOddDifference - imagEvenDifference
                output[low + 2 * width - 1] = imagOddDifference + realEvenDifference
                output[low + 2 * width] = realOddDifference + imagEvenDifference
                output[high + 2 * width - 1] = realEven - realOdd
                output[high + 2 * width] = imagOdd - imagEven
            }

            let end = start + width - 1
            let oddB = source[end + quarter]
            let oddD = source[end + 3 * quarter]
            let imag = -sqrtHalf * (oddB + oddD)
            let real = sqrtHalf * (oddB - oddD)
            output[out + width - 1] = real + source[end]
            output[out + 3 * width - 1] = source[end] - real
            output[out + width] = imag - source[end + 2 * quarter]
            output[out + 3 * width] = imag + source[end + 2 * quarter]
        }
    }
}

extension Kernel {
    func fftPlan(_ setup: Int64) throws -> ForwardFFT {
        let size = Int(try load(setup, Int32.self))
        guard (64...8192).contains(size), size.nonzeroBitCount == 1 else {
            throw KernelFault.invalidReferenceState
        }
        let plan: ForwardFFT
        if let cached = fftPlans[size] {
            plan = cached
        } else {
            let storage = try load(setup + 8, Int64.self)
            let trig = try floats(at: storage + Int64(size) * 4, count: size * 2)
            plan = ForwardFFT(size: size, trig: trig)
            fftPlans[size] = plan
        }
        return plan
    }
}
