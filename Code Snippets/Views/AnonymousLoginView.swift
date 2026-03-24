// Code Snippets/Views/AnonymousLoginView.swift
// Anonymous Login View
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

// MARK: ╔══ [ Code Snippets ] ═════╗
// MARK: ║ AnonymousLoginView.swift ║
// MARK: ╚══════════════════════════╝

// MARK: ╔═══[ TASK 2.2 | #470 – Anonymen Login integrieren ]═══╗
// MARK: ║       Login UI mit Button und Statusanzeige          ║
// MARK: ╚══════════════════════════════════════════════════════╝
// MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]════════════╗
// MARK: ║ UserViewModel vom App Start in die Login View durchreichen  ║
// MARK: ╚══════════════════════════════════════════════════════════════╝

struct AnonymousLoginView: View {
    // Nutzt das vom App Start übergebene UserViewModel
    @ObservedObject var userViewModel: UserViewModel

    var body: some View {
        VStack(spacing: 16) {
            // Titelbereich der Login Ansicht
            Text("Tickets App")
                .font(.title2)
                .bold()

            // Zeigt den aktuellen Login Status an
            Text(userViewModel.isLoggedIn ? "User ist angemeldet" : "User ist nicht angemeldet")

            Button("Anonym anmelden") {
                // Löst den anonymen Login aus
                userViewModel.signInAnonymously()
            }
            .buttonStyle(.borderedProminent)
        }
        // Abstand zum Screen Rand
        .padding()
    }
}
