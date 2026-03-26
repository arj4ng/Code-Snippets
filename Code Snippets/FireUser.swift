// Code Snippets/FireUser.swift
// Fire User Model
//
// Created by Arjang Khademi on 26.03.2026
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

// MARK: ╔══ [ Code Snippets ] ═══╗
// MARK: ║     FireUser.swift     ║
// MARK: ╚════════════════════════╝

// MARK: ╔═══[ TASK 3.2 | #477 – Model für User anlegen ]══╗
// MARK: ║ User Modell für Firestore Speicherung und Laden ║
// MARK: ╚═════════════════════════════════════════════════╝

struct User: Codable, Identifiable {
    // eindeutige kennung des users
    let id: String
    // registrierungsdatum des users
    let registeredOn: Date
}
