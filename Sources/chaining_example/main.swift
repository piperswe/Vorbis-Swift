import ExampleSupport
import Foundation

do { try Examples.chaining() } catch {
    FileHandle.standardError.write(Data(("chaining_example: \(error)\n").utf8))
    exit(1)
}
