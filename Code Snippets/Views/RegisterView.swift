// Code Snippets/Views/RegisterView.swift
// Register View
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
// MARK: ║   RegisterView.swift   ║
// MARK: ╚════════════════════════╝

struct RegisterView: View {
    // Ermöglicht das Zurückgehen zur Login View
    @Environment(\.dismiss) private var dismiss
    // Nutzt den globalen Auth State aus der App
    @ObservedObject var userViewModel: UserViewModel

    // MARK: ╔═══[ TASK 2.4 | #472 – Login und RegisterView ]════╗
    // MARK: ║  Eingaben für Register UI als lokaler View State  ║
    // MARK: ╚═══════════════════════════════════════════════════╝

    // Hält die Email Eingabe
    @State private var email = ""
    // Hält die Passwort Eingabe
    @State private var password = ""

    // MARK: ╔═══[ TASK 2.4 | #472 – Login und RegisterView ]════════════╗
    // MARK: ║ Register UI mit Platzhalter Buttons und Wechsel zum Login ║
    // MARK: ╚═══════════════════════════════════════════════════════════╝

    var body: some View {
        // Gruppiert alle Register Eingaben und Buttons
        VStack(spacing: 16) {
            // Zeigt den Titel der Register Seite
            Text("Registrieren")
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

            // MARK: ╔═══[ TASK 2.5 | #473 – Login mit E Mail und Passwort ]═════╗
            // MARK: ║ Registrierung mit E Mail und Passwort aus der Register UI ║
            // MARK: ╚═══════════════════════════════════════════════════════════╝
            
            // Führt die Registrierung über FirebaseAuth aus
            Button("Registrieren") {
                // Startet Registrierung mit den Eingabewerten
                userViewModel.registerWithEmail(email: email, password: password)
            }
            .buttonStyle(.borderedProminent)
            
            // Zeigt eine Fehlermeldung wenn die Registrierung fehlschlägt
            if let errorMessage = userViewModel.authErrorMessage {
                Text(errorMessage)
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
            }

            // Button für Rückweg zur Login View
            Button("Zurück zum Login") {
                // Springt zurück zur vorherigen Login View
                dismiss()
            }
            .font(.footnote)
        }
        // Setzt Abstand zum Rand für die komplette Register UI
        .padding()
    }
}
