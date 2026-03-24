// Code Snippets/ViewModels/UserViewModel.swift
// User ViewModel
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

import Foundation
import Firebase
import FirebaseAuth

// MARK: ╔══ [ Code Snippets ] ═════════╗
// MARK: ║ UserViewModel.swift          ║
// MARK: ╚══════════════════════════════╝

// MARK: ╔═══[ TASK 2.2 | #470 – Anonymen Login integrieren ]══╗
// MARK: ║ Auth Logik und User Verwaltung zentral im ViewModel ║
// MARK: ╚═════════════════════════════════════════════════════╝
// MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]════════════╗
// MARK: ║ Bestehenden User beim Start prüfen und Session übernehmen   ║
// MARK: ╚══════════════════════════════════════════════════════════════╝

final class UserViewModel: ObservableObject {
    // Hält den aktuell angemeldeten Firebase User
    @Published var user: FirebaseAuth.User?

    init() {
        // Prüft direkt beim Erstellen, ob ein User vorhanden ist
        checkForExistingUser()
    }

    var isLoggedIn: Bool {
        // True, sobald ein User Objekt vorhanden ist
        user != nil
    }

    func checkForExistingUser() {
        // Stoppt sofort, wenn keine Firebase Session vorhanden ist
        guard let currentUser = Auth.auth().currentUser else { return }
        // Übernimmt den bereits angemeldeten User in den State
        user = currentUser
    }

    func signInAnonymously() {
        // Startet den anonymen Firebase Login
        Auth.auth().signInAnonymously { [weak self] authResult, error in
            if let error {
                // Fehlerausgabe für Debugging im Terminal
                print(error.localizedDescription)
                return
            }

            // Speichert den eingeloggenen User im ViewModel
            self?.user = authResult?.user
            // Bestätigung mit UID in der Konsole
            print("Anonymous login successful: \(self?.user?.uid ?? "unknown")")
        }
    }
}
