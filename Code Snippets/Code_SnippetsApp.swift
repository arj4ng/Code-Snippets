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
import FirebaseCore
import FirebaseCrashlytics

// MARK: ╔══ [ Code Snippets ] ═════╗
// MARK: ║  Code_SnippetsApp.swift  ║
// MARK: ╚══════════════════════════╝

@main
struct Code_SnippetsApp: App {
    
    // MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]════╗
    // MARK: ║ UserViewModel direkt beim App Start initialisieren ║
    // MARK: ╚════════════════════════════════════════════════════╝
    
    // hält den globalen auth status für den app start
    @StateObject private var userViewModel = UserViewModel()

    // MARK: ╔═══[ TASK 1.4 | #463 – Firebase Initialisierung ]═════════════╗
    // MARK: ║ Firebase beim App Start konfigurieren und Logging minimieren ║
    // MARK: ╚══════════════════════════════════════════════════════════════╝
    
    // MARK: ╔═══[ TASK 1.6 | #467 – Crashlytics integrieren ]═══╗
    // MARK: ║       Crashlytics beim App Start aktivieren       ║
    // MARK: ╚═══════════════════════════════════════════════════╝
    
    init() {
        // reduziert firebase log ausgaben in der konsole
        FirebaseConfiguration.shared.setLoggerLevel(.min)
        
        // initialisiert firebase beim app start
        FirebaseApp.configure()
        
        // aktiviert automatische crashlytics sammlung
        Crashlytics.crashlytics().setCrashlyticsCollectionEnabled(true)
    }

    // MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]═════════╗
    // MARK: ║ Je nach Login Status Login View oder Home View anzeigen ║
    // MARK: ╚═════════════════════════════════════════════════════════╝
    
    var body: some Scene {
        WindowGroup {
            Group {
                
                // zeigt je nach login status die passende start view
                if userViewModel.isLoggedIn {
                    HomeView(userViewModel: userViewModel)
                } else {
                    LoginView(userViewModel: userViewModel)
                }
            }
            .onAppear {
                
                // prüft session erst nach firebase initialisierung im app start
                userViewModel.checkForExistingUser()
            }
        }
    }
}
