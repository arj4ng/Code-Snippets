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

// MARK: ╔══ [ Code Snippets ] ═══╗
// MARK: ║  UserViewModel.swift   ║
// MARK: ╚════════════════════════╝

final class UserViewModel: ObservableObject {
    // hält den aktuell angemeldeten firebase user
    @Published var user: FirebaseAuth.User?
    // hält die letzte auth fehlermeldung für die ui
    @Published var authErrorMessage: String?

    // MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]═══╗
    // MARK: ║     Beim Start auf bestehende Session prüfen      ║
    // MARK: ╚═══════════════════════════════════════════════════╝
    
    init() {
        // startet ohne direkten firebase auth zugriff
        user = nil
    }

    var isLoggedIn: Bool {
        // true, sobald ein user objekt vorhanden ist
        user != nil
    }

    // MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]═══╗
    // MARK: ║      Bestehenden User mit guard übernehmen        ║
    // MARK: ╚═══════════════════════════════════════════════════╝
    
    func checkForExistingUser() {
        // stoppt, falls firebase noch nicht initialisiert wurde
        guard FirebaseApp.app() != nil else { return }
        // stoppt sofort, wenn keine firebase session vorhanden ist
        guard let currentUser = Auth.auth().currentUser else { return }
        // übernimmt den bereits angemeldeten user in den state
        user = currentUser
    }

    // MARK: ╔═══[ TASK 2.2 | #470 – Anonymen Login integrieren ]═══╗
    // MARK: ║   Anonyme Anmeldung über FirebaseAuth durchführen    ║
    // MARK: ╚══════════════════════════════════════════════════════╝
    
    func signInAnonymously() {
        // startet den anonymen firebase login
        Auth.auth().signInAnonymously { [weak self] authResult, error in
            if let error {
                // fehlerausgabe für debugging im terminal
                print(error.localizedDescription)
                // speichert die fehlermeldung für die ui
                self?.authErrorMessage = error.localizedDescription
                return
            }

            // speichert den eingeloggenen user im viewmodel
            self?.user = authResult?.user
            // löscht alte fehlermeldungen nach erfolgreichem login
            self?.authErrorMessage = nil
            // bestätigung mit uid in der konsole
            print("Anonymous login successful: \(self?.user?.uid ?? "unknown")")
        }
    }

    // MARK: ╔═══[ TASK 2.5 | #473 – Login mit E Mail und Passwort ]═════╗
    // MARK: ║ Login mit E Mail und Passwort über FirebaseAuth ausführen ║
    // MARK: ╚═══════════════════════════════════════════════════════════╝
    
    func signInWithEmail(email: String, password: String) {
        // startet den e mail passwort login
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] authResult, error in
            if let error {
                // speichert den auth fehler für die ui
                self?.authErrorMessage = error.localizedDescription
                return
            }
            
            // speichert den eingeloggenen user im viewmodel
            self?.user = authResult?.user
            // löscht alte fehlermeldungen nach erfolgreichem login
            self?.authErrorMessage = nil
        }
    }

    // MARK: ╔═══[ TASK 2.5 | #473 – Login mit E Mail und Passwort ]═════════════╗
    // MARK: ║ Registrierung mit E Mail und Passwort über FirebaseAuth ausführen ║
    // MARK: ╚═══════════════════════════════════════════════════════════════════╝
    
    func registerWithEmail(email: String, password: String) {
        // startet die registrierung mit e mail passwort
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authResult, error in
            if let error {
                // speichert den auth fehler für die ui
                self?.authErrorMessage = error.localizedDescription
                return
            }
            
            // speichert den neu registrierten user im viewmodel
            self?.user = authResult?.user
            // löscht alte fehlermeldungen nach erfolgreicher registrierung
            self?.authErrorMessage = nil
        }
    }

    // MARK: ╔═══[ TASK 2.4 | #472 – Logout integrieren ]════════╗
    // MARK: ║ User abmelden und lokalen auth state zurücksetzen ║
    // MARK: ╚═══════════════════════════════════════════════════╝
    
    func signOut() {
        do {
            // meldet den aktuell angemeldeten user bei firebase ab
            try Auth.auth().signOut()
            // setzt den lokalen user state zurück
            user = nil
        } catch {
            // gibt fehler beim logout in der konsole aus
            print(error.localizedDescription)
        }
    }
}
