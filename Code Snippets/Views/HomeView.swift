// Code Snippets/Views/HomeView.swift
// Home View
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
// MARK: ║     HomeView.swift     ║
// MARK: ╚════════════════════════╝

struct HomeView: View {
    
    // MARK: ╔═══[ TASK 2.4 | #472 – Logout integrieren ]═════════════╗
    // MARK: ║ UserViewModel für Logout Action in Home View verwenden ║
    // MARK: ╚════════════════════════════════════════════════════════╝
    
    // Übernimmt den globalen Auth State aus der App
    @ObservedObject var userViewModel: UserViewModel

    // MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]═══════════╗
    // MARK: ║ Erste reguläre View für bereits angemeldete User anzeigen ║
    // MARK: ╚═══════════════════════════════════════════════════════════╝
    
    // MARK: ╔═══[ TASK 2.4 | #472 – Logout integrieren ]════════════════════╗
    // MARK: ║ Logout Button anzeigen und signOut aus UserViewModel aufrufen ║
    // MARK: ╚═══════════════════════════════════════════════════════════════╝
    
    var body: some View {
        // Gruppiert Begrüßung und Logout Aktion
        VStack(spacing: 16) {
            // Inhalt nach erfolgreicher Anmeldung
            Text("Willkommen in der App")
                .font(.title2)

            Button("Logout") {
                // Meldet den User ab und zeigt danach den Login Screen
                userViewModel.signOut()
            }
            .buttonStyle(.borderedProminent)
        }
        // Setzt Abstand zum Rand für die komplette Home UI
        .padding()
    }
}
