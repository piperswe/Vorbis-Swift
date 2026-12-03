import ExampleSupport
import Foundation

do { try Examples.seeking() } catch {
    FileHandle.standardError.write(Data(("seeking_example: \(error)\n").utf8))
    exit(1)
}
