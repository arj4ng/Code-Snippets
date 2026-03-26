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
    // MARK: ║ UserViewModel für logout action in home view verwenden ║
    // MARK: ╚════════════════════════════════════════════════════════╝
    
    // Übernimmt den globalen auth state aus der app
    @ObservedObject var userViewModel: UserViewModel

    // MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]═══════════╗
    // MARK: ║ erste reguläre view für bereits angemeldete user anzeigen ║
    // MARK: ╚═══════════════════════════════════════════════════════════╝
    
    // MARK: ╔═══[ TASK 2.4 | #472 – Logout integrieren ]════════════════════╗
    // MARK: ║ logout button anzeigen und signout aus userviewmodel aufrufen ║
    // MARK: ╚═══════════════════════════════════════════════════════════════╝
    
    var body: some View {
        VStack(spacing: 16) {
            
            // inhalt nach erfolgreicher anmeldung
            Text("Willkommen in der App")
                .font(.title2)

            Button("Logout") {
                
                // meldet den user ab und zeigt danach den login screen
                userViewModel.signOut()
            }
            .buttonStyle(.borderedProminent)
        }
        
        // setzt abstand zum rand für die komplette home ui
        .padding()
    }
}
