import Foundation
let fm = FileManager.default
let root = fm.temporaryDirectory.appendingPathComponent(UUID().uuidString)
defer { try? fm.removeItem(at: root) }
let shared = root.appendingPathComponent("group", isDirectory: true)
let support = root.appendingPathComponent("support", isDirectory: true)
try fm.createDirectory(at: shared, withIntermediateDirectories: true)
let standard = try PrincegrammStorage.resolve(shared: shared, support: support)
precondition(!standard.isPrivate && standard.url == shared)
let isolated = try PrincegrammStorage.resolve(shared: nil, support: support)
precondition(isolated.isPrivate && isolated.url != shared)
let marker = isolated.url.appendingPathComponent("probe")
try Data("ok".utf8).write(to: marker)
for url in [nil, shared] {
    let reopened = try PrincegrammStorage.resolve(shared: url, support: support)
    precondition(reopened.url == isolated.url && reopened.isPrivate)
    let bytes = try Data(contentsOf: reopened.url.appendingPathComponent("probe"))
    precondition(bytes == Data("ok".utf8))
}
do {
    _ = try PrincegrammStorage.resolve(shared: nil, support: marker)
    fatalError("Expected filesystem error")
} catch {}
print("OK: shared and private containers, restart, signing change, storage error")
