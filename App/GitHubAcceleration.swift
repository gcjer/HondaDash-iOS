import Foundation

/// Optional mirror acceleration for GitHub release downloads and release metadata.
/// Users can turn it off in Settings if a mirror is unavailable or slow.
enum GitHubAcceleration {
    static let defaultsKey = "githubAccelerationEnabled"
    static let mirrors = [
        "https://ghfast.top/",
        "https://gh-proxy.com/",
        "https://ghproxy.net/"
    ]

    static var isEnabled: Bool {
        let defaults = UserDefaults.standard
        if defaults.object(forKey: defaultsKey) == nil { return true }
        return defaults.bool(forKey: defaultsKey)
    }

    static func setEnabled(_ enabled: Bool) {
        UserDefaults.standard.set(enabled, forKey: defaultsKey)
    }

    static func urls(for url: URL) -> [URL] {
        guard isEnabled, url.scheme == "https",
              let host = url.host?.lowercased(),
              host == "github.com" || host == "raw.githubusercontent.com" else {
            return [url]
        }
        let full = url.absoluteString
        var result: [URL] = []
        for mirror in mirrors {
            if let candidate = URL(string: mirror + full), !result.contains(candidate) {
                result.append(candidate)
            }
        }
        result.append(url)
        return result
    }
}
