import ExampleSupport
import Foundation

do { try Examples.encode() } catch {
    FileHandle.standardError.write(Data(("encoder_example: \(error)\n").utf8))
    exit(1)
}
