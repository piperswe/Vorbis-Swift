// Adapted from Xiph.Org libvorbis 1.3.7 lib/res0.c. See LICENSE.

enum ResidueForwardPath {
    case buffered(ResidueForwardPlan)
    case reference
}

struct ResidueForwardPlan {
    let begin: Int
    let width: Int
    let partitionCount: Int
    let classCount: Int
    let phraseDimensions: Int
    let phraseCodes: [Int32]
    let phraseLengths: [UInt8]
    let stages: [[ResidueEncodingBook?]]

    init?(kernel: Kernel, lookup: Int64) throws {
        let info = try kernel.load(lookup, Int64.self)
        let first = try kernel.load(info, Int64.self)
        let end = try kernel.load(info + 8, Int64.self)
        let group = try kernel.load(info + 16, Int32.self)
        let classes = try kernel.load(info + 20, Int32.self)
        let stageCount = try kernel.load(lookup + 12, Int32.self)
        let phrasebook = try kernel.load(lookup + 24, Int64.self)
        let phraseSize = try kernel.load(phrasebook, Int64.self)
        let entries = try kernel.load(phrasebook + 8, Int64.self)
        guard (0...32768).contains(first), (first...32768).contains(end), (1...32768).contains(group),
              (1...64).contains(classes), (0...8).contains(stageCount), (1...8).contains(phraseSize),
              (1...8192).contains(entries) else { return nil }
        let definition = try kernel.load(phrasebook + 24, Int64.self)
        guard try kernel.load(definition + 8, Int64.self) == entries else { return nil }
        begin = Int(first)
        width = Int(group)
        partitionCount = Int((end - first) / Int64(group))
        classCount = Int(classes)
        phraseDimensions = Int(phraseSize)
        phraseCodes = try kernel.int32s(at: kernel.load(phrasebook + 40, Int64.self), count: Int(entries))
        phraseLengths = try kernel.bytes(at: kernel.load(definition + 16, Int64.self), count: Int(entries))
        guard phraseLengths.allSatisfy({ $0 <= 32 }) else { return nil }

        let masks = try kernel.int32s(at: info + 32, count: Int(classes))
        let pointers = try kernel.int64s(at: kernel.load(lookup + 32, Int64.self), count: Int(classes))
        var books = [[ResidueEncodingBook?]](
            repeating: [ResidueEncodingBook?](repeating: nil, count: Int(classes)), count: Int(stageCount))
        for stage in books.indices {
            for classification in masks.indices where masks[classification] & (Int32(1) << stage) != 0 {
                let address = try kernel.load(pointers[classification] + Int64(stage) * 8, Int64.self)
                if address != 0 {
                    guard let book = try kernel.planResidueEncodingBook(address) else { return nil }
                    books[stage][classification] = book
                }
            }
        }
        stages = books
    }
}

extension Kernel {
    func forwardInterleavedResidue(_ pack: Int64, _ block: Int64, _ lookup: Int64, _ input: Int64,
                                   _ activity: Int64, _ channels: Int32, _ assignments: Int64) throws -> Int32? {
        let frames = Int(try load(block + 72, Int32.self)) / 2
        guard (1...8).contains(channels), (1...4096).contains(frames) else { return nil }
        let channelCount = Int(channels)
        guard try int32s(at: activity, count: channelCount).contains(where: { $0 != 0 }) else { return 0 }

        let path: ResidueForwardPath
        if let cached = residueForwardPaths[lookup] {
            path = cached
        } else {
            path = try ResidueForwardPlan(kernel: self, lookup: lookup).map(ResidueForwardPath.buffered) ?? .reference
            residueForwardPaths[lookup] = path
        }
        guard case .buffered(let plan) = path else { return nil }
        guard plan.partitionCount > 0, !plan.stages.isEmpty else { return 0 }
        let sampleCount = plan.partitionCount * plan.width
        guard plan.begin + sampleCount <= frames * channelCount else { return nil }
        let classes = try int64s(at: load(assignments, Int64.self), count: plan.partitionCount).map(Int.init)
        guard classes.allSatisfy({ (0..<plan.classCount).contains($0) }),
              let writer = bitWriters[pack]?.writer else { return nil }

        let planes = try int64s(at: input, count: channelCount).map { try int32s(at: $0, count: frames) }
        var samples = [Int32](repeating: 0, count: sampleCount)
        for (channel, plane) in planes.enumerated() {
            let start = (channel + channelCount - plan.begin % channelCount) % channelCount
            for index in stride(from: start, to: sampleCount, by: channelCount) {
                samples[index] = plane[(plan.begin + index) / channelCount]
            }
        }

        var phraseBits: Int64 = 0
        var postBits: Int64 = 0
        for (stage, books) in plan.stages.enumerated() {
            for first in stride(from: 0, to: classes.count, by: plan.phraseDimensions) {
                let end = min(first + plan.phraseDimensions, classes.count)
                if stage == 0 {
                    var entry = 0
                    for partition in first..<first + plan.phraseDimensions {
                        entry *= plan.classCount
                        if partition < end { entry += classes[partition] }
                    }
                    if entry < plan.phraseCodes.count {
                        let length = Int(plan.phraseLengths[entry])
                        guard writer.write(UInt32(bitPattern: plan.phraseCodes[entry]), bits: length) else {
                            throw KernelFault.invalidReferenceState
                        }
                        phraseBits += Int64(length)
                    }
                }
                for partition in first..<end {
                    guard let book = books[classes[partition]] else { continue }
                    let start = partition * plan.width
                    let stop = start + plan.width / book.dimensions * book.dimensions
                    for offset in stride(from: start, to: stop, by: book.dimensions) {
                        let word = book.quantize(&samples, at: offset)
                        guard writer.write(word.code, bits: word.length) else { throw KernelFault.invalidReferenceState }
                        postBits += Int64(word.length)
                    }
                }
            }
        }
        try store(lookup + 56, (try load(lookup + 56, Int64.self)) &+ postBits)
        try store(lookup + 64, (try load(lookup + 64, Int64.self)) &+ phraseBits)
        return 0
    }
}
