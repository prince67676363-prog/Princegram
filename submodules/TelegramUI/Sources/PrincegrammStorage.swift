import Foundation

// Keep an installation on its existing private store across re-signing.
struct PrincegrammStorage {
    let url: URL
    let isPrivate: Bool

    static func resolve(shared: URL?, support: URL, files: FileManager = .default) throws -> PrincegrammStorage {
        let local = support.appendingPathComponent("PrincegrammData", isDirectory: true)
        if let shared = shared, !files.fileExists(atPath: local.path) {
            return PrincegrammStorage(url: shared, isPrivate: false)
        }
        try files.createDirectory(at: local, withIntermediateDirectories: true, attributes: nil)
        return PrincegrammStorage(url: local, isPrivate: true)
    }
}
