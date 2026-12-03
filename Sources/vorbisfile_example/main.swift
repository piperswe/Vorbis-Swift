import ExampleSupport
import Foundation

do { try Examples.decodeFile() } catch {
    FileHandle.standardError.write(Data(("vorbisfile_example: \(error)\n").utf8))
    exit(1)
}
