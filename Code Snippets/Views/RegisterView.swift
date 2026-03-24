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

            // Platzhalter Button für spätere Register Funktion
            Button("Registrieren") {
                // Platzhalter für spätere Register Funktion
            }
            .buttonStyle(.borderedProminent)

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
