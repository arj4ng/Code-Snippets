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
// MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]════════════╗
// MARK: ║ User Status beim Start prüfen und passende Start View zeigen ║
// MARK: ╚══════════════════════════════════════════════════════════════╝

@main
struct Code_SnippetsApp: App {
    // Hält den globalen Auth Status für den App Start
    @StateObject private var userViewModel = UserViewModel()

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
            // Zeigt je nach Login Status die passende Start View
            if userViewModel.isLoggedIn {
                HomeView()
            } else {
                AnonymousLoginView(userViewModel: userViewModel)
            }
        }
    }
}
