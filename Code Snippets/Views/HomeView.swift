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

// MARK: ╔═══[ TASK 2.3 | #471 – App Start konfigurieren ]════════════╗
// MARK: ║ Erste reguläre View für bereits angemeldete User anzeigen   ║
// MARK: ╚══════════════════════════════════════════════════════════════╝

struct HomeView: View {
    var body: some View {
        // Inhalt nach erfolgreicher Anmeldung
        Text("Willkommen in der App")
            .font(.title2)
            .padding()
    }
}
