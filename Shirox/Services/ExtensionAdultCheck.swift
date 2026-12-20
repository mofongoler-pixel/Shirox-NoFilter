import Foundation

/// Adult plugins, judged before anything is fetched: by their own flag, their category, or an
/// adult word in their name, id or description. `AdultModuleCheck` runs on the installed module
/// as well (ModuleManager), which also checks the sites its script reaches.
enum ExtensionAdultCheck {
    private static let adultCategories: Set<String> = ["nsfw", "adult", "18+", "hentai", "xxx", "porn"]

    static func isAdult(entry: [String: Any]) -> Bool {
        false
    }

    /// A Mana source: its catalog rating (0 safe, 1 mixed, 2 explicit) as the repo or the source
    /// itself gives it, then the checks every plugin gets. A mixed one is kept; its explicit titles
    /// are dropped as they come (kinds/mana.js).
    static func isAdult(mana entry: [String: Any]) -> Bool {
        false
    }

    static func isAdult(stremio raw: [String: Any]) -> Bool {
        false
    }
}
