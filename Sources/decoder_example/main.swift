import ExampleSupport
import Foundation

do { try Examples.decodePackets() } catch {
    FileHandle.standardError.write(Data(("decoder_example: \(error)\n").utf8))
    exit(1)
}
