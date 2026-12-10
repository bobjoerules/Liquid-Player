import Foundation

enum APIConfig {
    private static let spicyKeyKey = "LiquidPlayer.spicyLyricsApiKey"
    private static let spicyBridgeUrlKey = "LiquidPlayer.spicyLyricsSdkBridgeUrl"
    private static let spotifyClientIdKey = "LiquidPlayer.spotifyClientId"
    private static let spotifyClientSecretKey = "LiquidPlayer.spotifyClientSecret"
    private static let spotifyRedirectUriKey = "LiquidPlayer.spotifyRedirectUri"
    // Hosted bridge page running @spicylyrics/client-sdk on an allowed Website app origin
    static let defaultSpicyLyricsSdkBridgeUrl = "https://spicylyrics.bobjoerules.com"

    // Default publishable Website app key for Liquid Player (public by design per Spicy Lyrics SDK docs)
    static let defaultSpicyLyricsApiKey = "sl_pk_lnvp8kVCkrhDwCZhsI0TpgKRGbInK9Icy9r26uj5MS4"
    static let defaultSpotifyClientId = "22c28b6eda464ae89cd44842e6e9e070"
    static let defaultSpotifyClientSecret = ""
    static let defaultSpotifyRedirectUri = "liquidplayer://callback"

    static var spicyLyricsApiKey: String {
        get {
            if let saved = UserDefaults.standard.string(forKey: spicyKeyKey), !saved.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return saved.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            if let envKey = ProcessInfo.processInfo.environment["SPICY_LYRICS_API_KEY"], !envKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return envKey.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            if let plistKey = Bundle.main.object(forInfoDictionaryKey: "SpicyLyricsApiKey") as? String, !plistKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return plistKey.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            return defaultSpicyLyricsApiKey
        }
        set {
            UserDefaults.standard.set(newValue.trimmingCharacters(in: .whitespacesAndNewlines), forKey: spicyKeyKey)
        }
    }

    static var isSpicyLyricsConnected: Bool {
        !spicyLyricsApiKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    static var spicyLyricsSdkBridgeUrl: String {
        get {
            if let saved = UserDefaults.standard.string(forKey: spicyBridgeUrlKey), !saved.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return saved.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            if let envUrl = ProcessInfo.processInfo.environment["SPICY_LYRICS_SDK_BRIDGE_URL"], !envUrl.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return envUrl.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            if let plistUrl = Bundle.main.object(forInfoDictionaryKey: "SpicyLyricsSdkBridgeUrl") as? String, !plistUrl.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return plistUrl.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            return defaultSpicyLyricsSdkBridgeUrl
        }
        set {
            UserDefaults.standard.set(newValue.trimmingCharacters(in: .whitespacesAndNewlines), forKey: spicyBridgeUrlKey)
        }
    }

    static var spotifyClientId: String {
        get {
            if let saved = UserDefaults.standard.string(forKey: spotifyClientIdKey), !saved.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return saved.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            if let envKey = ProcessInfo.processInfo.environment["SPOTIFY_CLIENT_ID"], !envKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return envKey.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            if let plistKey = Bundle.main.object(forInfoDictionaryKey: "SpotifyClientId") as? String, !plistKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return plistKey.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            return defaultSpotifyClientId
        }
        set {
            UserDefaults.standard.set(newValue.trimmingCharacters(in: .whitespacesAndNewlines), forKey: spotifyClientIdKey)
        }
    }

    static var spotifyClientSecret: String {
        get {
            if let saved = UserDefaults.standard.string(forKey: spotifyClientSecretKey), !saved.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return saved.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            if let envKey = ProcessInfo.processInfo.environment["SPOTIFY_CLIENT_SECRET"], !envKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return envKey.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            if let plistKey = Bundle.main.object(forInfoDictionaryKey: "SpotifyClientSecret") as? String, !plistKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return plistKey.trimmingCharacters(in: .whitespacesAndNewlines)
            }
            return defaultSpotifyClientSecret
        }
        set {
            UserDefaults.standard.set(newValue.trimmingCharacters(in: .whitespacesAndNewlines), forKey: spotifyClientSecretKey)
        }
    }

    static var spotifyRedirectUri: String {
        get {
            UserDefaults.standard.string(forKey: spotifyRedirectUriKey) ?? defaultSpotifyRedirectUri
        }
        set {
            UserDefaults.standard.set(newValue, forKey: spotifyRedirectUriKey)
        }
    }

    static func resetToDefaults() {
        UserDefaults.standard.removeObject(forKey: spicyKeyKey)
        UserDefaults.standard.removeObject(forKey: spotifyClientIdKey)
        UserDefaults.standard.removeObject(forKey: spotifyClientSecretKey)
        UserDefaults.standard.removeObject(forKey: spotifyRedirectUriKey)
    }
}
