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
import FirebaseCore
import FirebaseAuth

// MARK: ╔══ [ Code Snippets ] ═════════╗
// MARK: ║ UserViewModel.swift          ║
// MARK: ╚══════════════════════════════╝

final class UserViewModel: ObservableObject {
    // Hält den aktuell angemeldeten Firebase User
    @Published var user: FirebaseAuth.User?
    // Hält die letzte Auth Fehlermeldung für die UI
    @Published var authErrorMessage: String?

    // MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]═══╗
    // MARK: ║     Beim Start auf bestehende Session prüfen      ║
    // MARK: ╚═══════════════════════════════════════════════════╝
    
    init() {
        // Startet ohne direkten Firebase Auth Zugriff
        user = nil
    }

    var isLoggedIn: Bool {
        // True, sobald ein User Objekt vorhanden ist
        user != nil
    }

    // MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]═══╗
    // MARK: ║      Bestehenden User mit guard übernehmen        ║
    // MARK: ╚═══════════════════════════════════════════════════╝
    
    func checkForExistingUser() {
        // Stoppt, falls Firebase noch nicht initialisiert wurde
        guard FirebaseApp.app() != nil else { return }
        // Stoppt sofort, wenn keine Firebase Session vorhanden ist
        guard let currentUser = Auth.auth().currentUser else { return }
        // Übernimmt den bereits angemeldeten User in den State
        user = currentUser
    }

    // MARK: ╔═══[ TASK 2.2 | #470 – Anonymen Login integrieren ]═══╗
    // MARK: ║   Anonyme Anmeldung über FirebaseAuth durchführen    ║
    // MARK: ╚══════════════════════════════════════════════════════╝
    
    func signInAnonymously() {
        // Startet den anonymen Firebase Login
        Auth.auth().signInAnonymously { [weak self] authResult, error in
            if let error {
                // Fehlerausgabe für Debugging im Terminal
                print(error.localizedDescription)
                // Speichert die Fehlermeldung für die UI
                self?.authErrorMessage = error.localizedDescription
                return
            }

            // Speichert den eingeloggenen User im ViewModel
            self?.user = authResult?.user
            // Löscht alte Fehlermeldungen nach erfolgreichem Login
            self?.authErrorMessage = nil
            // Bestätigung mit UID in der Konsole
            print("Anonymous login successful: \(self?.user?.uid ?? "unknown")")
        }
    }

    // MARK: ╔═══[ TASK 2.5 | #473 – Login mit E Mail und Passwort ]═════╗
    // MARK: ║ Login mit E Mail und Passwort über FirebaseAuth ausführen ║
    // MARK: ╚═══════════════════════════════════════════════════════════╝
    
    func signInWithEmail(email: String, password: String) {
        // Startet den E Mail Passwort Login
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] authResult, error in
            if let error {
                // Speichert den Auth Fehler für die UI
                self?.authErrorMessage = error.localizedDescription
                return
            }
            
            // Speichert den eingeloggenen User im ViewModel
            self?.user = authResult?.user
            // Löscht alte Fehlermeldungen nach erfolgreichem Login
            self?.authErrorMessage = nil
        }
    }

    // MARK: ╔═══[ TASK 2.5 | #473 – Login mit E Mail und Passwort ]═════════════╗
    // MARK: ║ Registrierung mit E Mail und Passwort über FirebaseAuth ausführen ║
    // MARK: ╚═══════════════════════════════════════════════════════════════════╝
    
    func registerWithEmail(email: String, password: String) {
        // Startet die Registrierung mit E Mail Passwort
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authResult, error in
            if let error {
                // Speichert den Auth Fehler für die UI
                self?.authErrorMessage = error.localizedDescription
                return
            }
            
            // Speichert den neu registrierten User im ViewModel
            self?.user = authResult?.user
            // Löscht alte Fehlermeldungen nach erfolgreicher Registrierung
            self?.authErrorMessage = nil
        }
    }

    // MARK: ╔═══[ TASK 2.4 | #472 – Logout integrieren ]════════╗
    // MARK: ║ User abmelden und lokalen Auth State zurücksetzen ║
    // MARK: ╚═══════════════════════════════════════════════════╝
    
    func signOut() {
        do {
            // Meldet den aktuell angemeldeten User bei Firebase ab
            try Auth.auth().signOut()
            // Setzt den lokalen User State zurück
            user = nil
        } catch {
            // Gibt Fehler beim Logout in der Konsole aus
            print(error.localizedDescription)
        }
    }
}
