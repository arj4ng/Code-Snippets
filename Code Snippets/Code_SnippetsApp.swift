// Code Snippets/Code_SnippetsApp.swift
// App Entry
//
// Created by Arjang Khademi on 24.03.2026
/*
  ╔════════════════════════════════════════════════════════╗
  ║  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗  ║
  ║ ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝  ║
  ║ ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗ ║
  ║ ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║ ║
  ║ ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝ ║
  ║ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝  ║
  ╚═════════════════════════════════════════ [ DEV TAG ] ══╝
*/

import SwiftUI
import Firebase
import FirebaseCrashlytics

// MARK: ╔══ [ Code Snippets ] ═════╗
// MARK: ║  Code_SnippetsApp.swift  ║
// MARK: ╚══════════════════════════╝

// MARK: ╔═══[ TASK 1.4 | #463 – Firebase Initialisierung ]═════════════╗
// MARK: ║ Firebase beim App Start konfigurieren und Logging minimieren ║
// MARK: ╚══════════════════════════════════════════════════════════════╝

// MARK: ╔═══[ TASK 1.6 | #467 – Crashlytics integrieren ]════╗
// MARK: ║              Crashlytics aktivieren                ║
// MARK: ╚════════════════════════════════════════════════════╝

@main
struct Code_SnippetsApp: App {
    init() {
        // Reduziert Firebase Log Ausgaben in der Konsole
        FirebaseConfiguration.shared.setLoggerLevel(.min)
        // Initialisiert Firebase beim App Start
        FirebaseApp.configure()
        // Aktiviert automatische Crashlytics Sammlung
        Crashlytics.crashlytics().setCrashlyticsCollectionEnabled(true)
    }

    var body: some Scene {
        WindowGroup {
            // Startet die App im Login Screen
            AnonymousLoginView()
        }
    }
}
