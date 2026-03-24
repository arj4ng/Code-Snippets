// Code Snippets/Views/LoginView.swift
// Login View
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

// MARK: ╔══ [ Code Snippets ] ═══╗
// MARK: ║     LoginView.swift    ║
// MARK: ╚════════════════════════╝

struct LoginView: View {
    
    // MARK: ╔═══[ TASK 2.2 | #470 – Anonymen Login integrieren ]════╗
    // MARK: ║ UserViewModel für temporären anonymen Login verwenden ║
    // MARK: ╚═══════════════════════════════════════════════════════╝
    
    // Nutzt den globalen Auth State aus der App
    @ObservedObject var userViewModel: UserViewModel

    // MARK: ╔═══[ TASK 2.4 | #472 – Login und RegisterView ]═══╗
    // MARK: ║   Eingaben für Login UI als lokaler View State   ║
    // MARK: ╚══════════════════════════════════════════════════╝

    // Hält die Email Eingabe
    @State private var email = ""
    // Hält die Passwort Eingabe
    @State private var password = ""

    // MARK: ╔═══[ TASK 2.4 | #472 – Login und RegisterView ]═════════════════╗
    // MARK: ║ Login UI mit Platzhalter Buttons und Wechsel zur Registrierung ║
    // MARK: ╚════════════════════════════════════════════════════════════════╝

    var body: some View {
        // Baut die Login Navigation Struktur auf
        NavigationStack {
            // Gruppiert alle Login Eingaben und Buttons
            VStack(spacing: 16) {
                // Zeigt den Titel der Login Seite
                Text("Login")
                    .font(.largeTitle)
                    .bold()

                // Eingabe Feld für die Email Adresse
                TextField("E Mail", text: $email)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)

                // Sichere Eingabe für das Passwort
                SecureField("Passwort", text: $password)
                    .textFieldStyle(.roundedBorder)

                // Platzhalter Button für späteren normalen Login
                Button("Einloggen") {
                    // Platzhalter für spätere Login Funktion
                }
                .buttonStyle(.borderedProminent)
                
                // MARK: ╔═══[ TASK 2.2 | #470 – Anonymen Login integrieren ]══════╗
                // MARK: ║ Temporären anonymen Login Button in Login View anzeigen ║
                // MARK: ╚═════════════════════════════════════════════════════════╝
                
                // Temporärer Button für anonymen App Einstieg
                Button("Anonym anmelden (temporär)") {
                    // Führt den anonymen Firebase Login aus
                    userViewModel.signInAnonymously()
                }
                .buttonStyle(.bordered)

                // Wechselt zur Registrierungs Ansicht
                NavigationLink("Noch kein Konto Registrieren", destination: RegisterView())
                    .font(.footnote)
            }
            // Setzt Abstand zum Rand für die komplette Login UI
            .padding()
        }
    }
}
