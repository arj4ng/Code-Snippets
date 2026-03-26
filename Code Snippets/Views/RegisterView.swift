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
    
    // ermöglicht das zurückgehen zur login view
    @Environment(\.dismiss) private var dismiss
    
    // nutzt den globalen auth state aus der app
    @ObservedObject var userViewModel: UserViewModel

    // MARK: ╔═══[ TASK 2.4 | #472 – Login und RegisterView ]════╗
    // MARK: ║  Eingaben für register ui als lokaler view state  ║
    // MARK: ╚═══════════════════════════════════════════════════╝

    // hält die email eingabe
    @State private var email = ""
    
    // hält die passwort eingabe
    @State private var password = ""
    
    // hält die name eingabe
    @State private var name = ""
    
    // hält das geburtsdatum
    @State private var birthDate = Date()
    
    // hält die auswahl für geschlecht
    @State private var gender = "not specified"
    
    // hält die auswahl für beruf
    @State private var job = "student"

    // MARK: ╔═══[ TASK 2.4 | #472 – Login und RegisterView ]════════════╗
    // MARK: ║ register ui mit platzhalter buttons und wechsel zum login ║
    // MARK: ╚═══════════════════════════════════════════════════════════╝

    var body: some View {
        VStack(spacing: 16) {
            Text("Registrieren")
                .font(.largeTitle)
                .bold()

            // eingabe feld für die email adresse
            TextField("E Mail", text: $email)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
                .autocorrectionDisabled()
                .textFieldStyle(.roundedBorder)

            // sichere eingabe für das passwort
            SecureField("Passwort", text: $password)
                .textFieldStyle(.roundedBorder)

            // MARK: ╔═══[ TASK 3.4 | #479 – User erweitern ]════════════╗
            // MARK: ║ zusätzliche register felder für fireuser daten     ║
            // MARK: ╚════════════════════════════════════════════════════╝

            // eingabe feld für den namen
            TextField("Name", text: $name)
                .textFieldStyle(.roundedBorder)

            // auswahl für das geburtsdatum
            DatePicker("Geburtsdatum", selection: $birthDate, displayedComponents: .date)

            // auswahl für geschlecht
            Picker("Geschlecht", selection: $gender) {
                Text("not specified").tag("not specified")
                Text("female").tag("female")
                Text("male").tag("male")
                Text("diverse").tag("diverse")
            }
            .pickerStyle(.menu)

            // auswahl für beruf
            Picker("Beruf", selection: $job) {
                Text("student").tag("student")
                Text("developer").tag("developer")
                Text("designer").tag("designer")
                Text("teacher").tag("teacher")
            }
            .pickerStyle(.menu)

            // MARK: ╔═══[ TASK 2.5 | #473 – Login mit E Mail und Passwort ]═════╗
            // MARK: ║ registrierung mit e mail und passwort aus der register ui ║
            // MARK: ╚═══════════════════════════════════════════════════════════╝
            
            // führt die registrierung über firebaseauth aus
            Button("Registrieren") {
                
                // startet registrierung mit den eingabewerten
                userViewModel.registerWithEmail(
                    email: email,
                    password: password,
                    name: name,
                    birthDate: birthDate,
                    gender: gender,
                    job: job
                )
            }
            .buttonStyle(.borderedProminent)
            
            // zeigt eine fehlermeldung wenn die registrierung fehlschlägt
            if let errorMessage = userViewModel.authErrorMessage {
                Text(errorMessage)
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
            }

            // button für rückweg zur login view
            Button("Zurück zum Login") {
                
                // springt zurück zur vorherigen login view
                dismiss()
            }
            .font(.footnote)
        }
        .padding()
    }
}
