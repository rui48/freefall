import AppKit
import Testing
@testable import FreefallApp

@MainActor @Test func dockDefaultsToVisibleAndPersistsBothChoices() throws {
    let suite = "local.freefall.zh.dock." + UUID().uuidString
    let store = try #require(UserDefaults(suiteName: suite))
    defer { store.removePersistentDomain(forName: suite) }
    store.set("Demo", forKey: "provider")
    let app = AppState(store: store)
    #expect(app.showInDock)
    #expect(app.dockPolicy == .regular)
    #expect(L10n.t("Show in Dock", language: .simplifiedChinese) == "在程序坞中显示")
    var changes: [NSApplication.ActivationPolicy] = []
    app.applyDockPolicy = { changes.append($0); return true }
    app.setShowInDock(false)
    #expect(!app.showInDock)
    #expect(changes == [.accessory])
    let next = AppState(store: store)
    #expect(next.dockPolicy == .accessory)
    next.applyDockPolicy = { changes.append($0); return true }
    next.setShowInDock(true)
    #expect(changes == [.accessory, .regular])
    #expect(AppState(store: store).showInDock)
}

@MainActor @Test func dockRejectsFailedChangeAndAllowsRetry() throws {
    let suite = "local.freefall.zh.dock." + UUID().uuidString
    let store = try #require(UserDefaults(suiteName: suite))
    defer { store.removePersistentDomain(forName: suite) }
    store.set("Demo", forKey: "provider")
    let app = AppState(store: store)
    app.applyDockPolicy = { _ in false }
    app.setShowInDock(false)
    #expect(app.dockChangeFailed)
    #expect(app.showInDock)
    #expect(store.object(forKey: "showInDock") == nil)
    app.applyDockPolicy = { _ in true }
    app.setShowInDock(false)
    #expect(!app.dockChangeFailed)
    #expect(!app.showInDock)
}
