import Foundation

@main
struct ReadinessCheck {
    static func main() throws {
        let fm = FileManager.default
        let directory = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        try fm.createDirectory(at: directory, withIntermediateDirectories: false)
        defer { try? fm.removeItem(at: directory) }

        let image = directory.appendingPathComponent("romfs.img")
        let save = directory.appendingPathComponent("save.fixture")
        let saveBytes = Data([42])
        try saveBytes.write(to: save)
        precondition(MK1RuntimeReadiness.check(in: directory) == .missing)
        try Data().write(to: image)
        precondition(MK1RuntimeReadiness.check(in: directory) == .empty)
        let handle = try FileHandle(forWritingTo: image)
        try handle.truncate(atOffset: 1)
        try handle.close()
        precondition(MK1RuntimeReadiness.check(in: directory) == .ready)
        precondition((try? Data(contentsOf: image)) == Data([0]))

        try fm.removeItem(at: image)
        try fm.createDirectory(at: image, withIntermediateDirectories: false)
        precondition(MK1RuntimeReadiness.check(in: directory) == .unavailable)
        try fm.removeItem(at: image)
        try fm.createSymbolicLink(at: image, withDestinationURL: save)
        precondition(MK1RuntimeReadiness.check(in: directory) == .unavailable)
        precondition((try? Data(contentsOf: save)) == saveBytes)

        let metadata: [String: Any] = [
            "MK1ExternalRuntimeRequired": true,
            "CFBundleDisplayName": "Mortal Kombat 1",
            "CFBundleShortVersionString": "1.29.0",
            "CFBundleVersion": "1.29.21"
        ]
        let info = MK1LauncherInfo(metadata: metadata)
        precondition(info.enabled && info.title == "Mortal Kombat 1")
        precondition(info.versionLabel == "Game 1.29.0 · Build 1.29.21")
        let unconfigured = MK1LauncherInfo(metadata: ["CFBundleVersion": " "])
        precondition(!unconfigured.enabled && unconfigured.versionLabel == "Game Unknown · Build Unknown")
        print("Passed: launcher metadata, opt-in, missing/empty/readable runtime, directory/symlink rejection, save and image preservation.")
    }
}
