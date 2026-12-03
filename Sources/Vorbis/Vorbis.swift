@_spi(Port) import VorbisDSP
public enum VorbisVersion {
    public static var string: String {
        let address = port_vorbis_version_string()
        return String(cString: UnsafePointer<CChar>(bitPattern: Int(address))!)
    }
}
