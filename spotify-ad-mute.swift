import Foundation

let adVolumePercent = 20
let stateFile = URL(fileURLWithPath: NSHomeDirectory()).appendingPathComponent(".spotify-ad-mute-volume")

let currentTrackURL = NSAppleScript(source: """
    if application "Spotify" is running then
        tell application "Spotify" to return spotify url of current track
    end if
    return ""
    """)!
let currentVolume = NSAppleScript(source: #"tell application "Spotify" to return sound volume"#)!

func execute(_ script: NSAppleScript) -> NSAppleEventDescriptor? {
    var error: NSDictionary?
    let result = script.executeAndReturnError(&error)
    return error == nil ? result : nil
}

func setVolume(_ volume: Int) {
    _ = execute(NSAppleScript(source: #"tell application "Spotify" to set sound volume to \#(volume)"#)!)
}

func log(_ message: String) {
    print("\(Date.now.formatted(.iso8601)) \(message)")
}

func update() {
    guard let url = execute(currentTrackURL)?.stringValue, !url.isEmpty else { return }
    let savedVolume = (try? String(contentsOf: stateFile, encoding: .utf8))
        .flatMap { Int($0.trimmingCharacters(in: .whitespacesAndNewlines)) }

    if url.hasPrefix("spotify:ad:") {
        guard savedVolume == nil, let volume = execute(currentVolume)?.int32Value else { return }
        try? String(volume).write(to: stateFile, atomically: true, encoding: .utf8)
        setVolume(Int(volume) * adVolumePercent / 100)
        log("ad detected, volume lowered")
    } else if let savedVolume {
        setVolume(savedVolume)
        try? FileManager.default.removeItem(at: stateFile)
        log("ad over, volume restored")
    }
}

setvbuf(stdout, nil, _IOLBF, 0)
Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in update() }
RunLoop.main.run()
