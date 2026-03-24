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

// MARK: ╔══ [ Code Snippets ] ═════╗
// MARK: ║  Code_SnippetsApp.swift  ║
// MARK: ╚══════════════════════════╝

// MARK: ╔═══[ TASK 1.4 | #463 – Firebase Initialisierung ]═════════════╗
// MARK: ║ Firebase beim App-Start konfigurieren und Logging minimieren ║
// MARK: ╚══════════════════════════════════════════════════════════════╝

@main
struct Code_SnippetsApp: App {
    init() {
        FirebaseConfiguration.shared.setLoggerLevel(.min)
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            // Placeholder Startansicht
            Text("Code Snippets")
        }
    }
}
