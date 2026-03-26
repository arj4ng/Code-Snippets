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
    // MARK: ║ UserViewModel für temporären anonymen login verwenden ║
    // MARK: ╚═══════════════════════════════════════════════════════╝
    
    // nutzt den globalen auth state aus der app
    @ObservedObject var userViewModel: UserViewModel

    // MARK: ╔═══[ TASK 2.4 | #472 – Login und RegisterView ]═══╗
    // MARK: ║   Eingaben für login ui als lokaler view state   ║
    // MARK: ╚══════════════════════════════════════════════════╝

    // hält die email eingabe
    @State private var email = ""
    // hält die passwort eingabe
    @State private var password = ""

    // MARK: ╔═══[ TASK 2.4 | #472 – Login und RegisterView ]═════════════════╗
    // MARK: ║ Login ui mit platzhalter buttons und wechsel zur registrierung ║
    // MARK: ╚════════════════════════════════════════════════════════════════╝

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Login")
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

                // platzhalter button für späteren normalen login
                Button("Einloggen") {
                    // führt den e mail passwort login aus
                    userViewModel.signInWithEmail(email: email, password: password)
                }
                .buttonStyle(.borderedProminent)
                
                // MARK: ╔═══[ TASK 2.2 | #470 – Anonymen Login integrieren ]══════╗
                // MARK: ║ temporären anonymen login button in login view anzeigen ║
                // MARK: ╚═════════════════════════════════════════════════════════╝
                
                // temporärer button für anonymen app einstieg
                Button("Anonym anmelden (temporär)") {
                    // führt den anonymen firebase login aus
                    userViewModel.signInAnonymously()
                }
                .buttonStyle(.bordered)

                // MARK: ╔═══[ TASK 2.5 | #473 – Login mit E Mail und Passwort ]═══════╗
                // MARK: ║ auth fehler aus dem viewmodel direkt in der login ui zeigen ║
                // MARK: ╚═════════════════════════════════════════════════════════════╝
                
                // zeigt eine fehlermeldung wenn der login fehlschlägt
                if let errorMessage = userViewModel.authErrorMessage {
                    Text(errorMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                }

                // wechselt zur registrierungs ansicht
                NavigationLink("Noch kein Konto Registrieren", destination: RegisterView(userViewModel: userViewModel))
                    .font(.footnote)
            }
            // setzt abstand zum rand für die komplette login ui
            .padding()
        }
    }
}
