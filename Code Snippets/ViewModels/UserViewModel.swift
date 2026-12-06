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
import FirebaseFirestore

// MARK: ╔══ [ Code Snippets ] ═══╗
// MARK: ║  UserViewModel.swift   ║
// MARK: ╚════════════════════════╝

final class UserViewModel: ObservableObject {
    
    // hält den aktuell angemeldeten fireuser aus firestore
    @Published var user: FireUser?
    
    // hält die letzte auth fehlermeldung für die ui
    @Published var authErrorMessage: String?
    
    // hält die auth uid des aktuell angemeldeten users
    @Published var authUserId: String?
    
    // firestore datenbank referenz
    private let db = Firestore.firestore()

    // MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]═══╗
    // MARK: ║     Beim Start auf bestehende Session prüfen      ║
    // MARK: ╚═══════════════════════════════════════════════════╝
    
    init() {
        // startet ohne direkten firebase auth zugriff
        user = nil
        // startet ohne gesetzte auth uid
        authUserId = nil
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
        
        // übernimmt die auth uid in den state
        authUserId = currentUser.uid
        
        // lädt den fireuser aus firestore
        fetchUser(id: currentUser.uid)
        
    }

    // MARK: ╔═══[ TASK 3.3 | #478 – User speichern und laden ]════╗
    // MARK: ║       neuen fireuser in firestore speichern         ║
    // MARK: ╚═════════════════════════════════════════════════════╝
    
    func createUser(id: String, name: String, birthDate: Date, gender: String, job: String) {
        
        // erstellt ein neues fireuser objekt
        let fireUser = FireUser(
            id: id,
            registeredOn: Date(),
            name: name,
            birthDate: birthDate,
            gender: gender,
            job: job
        )
        
        do {
            // speichert den user in der users collection unter der id
            try db.collection("users").document(id).setData(from: fireUser)
            
            // lädt den gespeicherten user direkt nach dem speichern
            fetchUser(id: id)
            
        } catch {
            // speichert firestore fehler für die ui
            authErrorMessage = error.localizedDescription
        }
    }

    // MARK: ╔═══[ TASK 3.3 | #478 – User speichern und laden ]═══╗
    // MARK: ║            fireuser aus firestore laden            ║
    // MARK: ╚════════════════════════════════════════════════════╝
    
    func fetchUser(id: String) {
        
        // lädt das user dokument aus der users collection
        db.collection("users").document(id).getDocument { [weak self] snapshot, error in
            if let error {
                
                // speichert ladefehler für die ui
                self?.authErrorMessage = error.localizedDescription
                return
            }
            
            do {
                // decodiert das dokument in ein fireuser modell
                let fireUser = try snapshot?.data(as: FireUser.self)
                
                // setzt den user im viewmodel
                self?.user = fireUser
                
            } catch {
                // speichert decode fehler für die ui
                self?.authErrorMessage = error.localizedDescription
            }
        }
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

            // übernimmt die auth uid für spätere firestore zugriffe
            self?.authUserId = authResult?.user.uid
            
            // löscht alte fehlermeldungen nach erfolgreichem login
            self?.authErrorMessage = nil
            
            // erstellt und lädt den user in firestore
            if let id = authResult?.user.uid {
                self?.createUser(
                    id: id,
                    name: "anonymous user",
                    birthDate: Date(),
                    gender: "not specified",
                    job: "not specified"
                )
            }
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
            
            // übernimmt die auth uid für spätere firestore zugriffe
            self?.authUserId = authResult?.user.uid
            
            // löscht alte fehlermeldungen nach erfolgreichem login
            self?.authErrorMessage = nil
            
            // lädt den vorhandenen user aus firestore
            if let id = authResult?.user.uid {
                self?.fetchUser(id: id)
            }
        }
    }

    // MARK: ╔═══[ TASK 2.5 | #473 – Login mit E Mail und Passwort ]═════════════╗
    // MARK: ║ Registrierung mit E Mail und Passwort über FirebaseAuth ausführen ║
    // MARK: ╚═══════════════════════════════════════════════════════════════════╝
    
    func registerWithEmail(email: String, password: String, name: String, birthDate: Date, gender: String, job: String) {
        
        // startet die registrierung mit e mail passwort
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authResult, error in
            if let error {
                
                // speichert den auth fehler für die ui
                self?.authErrorMessage = error.localizedDescription
                return
            }
            
            // übernimmt die auth uid für spätere firestore zugriffe
            self?.authUserId = authResult?.user.uid
            
            // löscht alte fehlermeldungen nach erfolgreicher registrierung
            self?.authErrorMessage = nil
            
            // erstellt und lädt den user in firestore
            if let id = authResult?.user.uid {
                self?.createUser(
                    id: id,
                    name: name,
                    birthDate: birthDate,
                    gender: gender,
                    job: job
                )
            }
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
            
            // setzt die auth uid zurück
            authUserId = nil
            
        } catch {
            
            // gibt fehler beim logout in der konsole aus
            print(error.localizedDescription)
        }
    }
}
