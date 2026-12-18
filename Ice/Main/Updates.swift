// Updates.swift
// Ice

import SwiftUI

/// This fork has no signed update feed yet.
@MainActor
final class UpdatesManager: NSObject, ObservableObject {
    private weak var appState: AppState?

    func performSetup(with appState: AppState) {
        self.appState = appState
    }

    @objc func checkForUpdates() {
        appState?.activate(withPolicy: .regular)
        appState?.openWindow(.settings)
        let alert = NSAlert()
        alert.messageText = "Updates are not configured for this fork."
        alert.informativeText = "Check the fork repository for updates."
        alert.runModal()
    }
}
