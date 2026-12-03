@_spi(Port) import VorbisDSP

public enum VorbisVersion {
    public static var string: String {
        let kernel = Kernel()
        return (try? String(decoding: kernel.stringBytes(at: kernel.port_vorbis_version_string()), as: UTF8.self))
            ?? "Xiph.Org libVorbis 1.3.7"
    }
}
