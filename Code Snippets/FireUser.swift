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

// MARK: ╔═══[ TASK 3.4 | #479 – User erweitern ]═══════════╗
// MARK: ║ zusätzliche user infos für personalisierte daten ║
// MARK: ╚══════════════════════════════════════════════════╝

struct FireUser: Codable, Identifiable {
    
    // eindeutige kennung des users
    let id: String
    
    // registrierungsdatum des users
    let registeredOn: Date
    
    // angezeigter name des users
    let name: String
    
    // geburtsdatum des users
    let birthDate: Date
    
    // ausgewähltes geschlecht als text
    let gender: String
    
    // ausgewählter beruf als text
    let job: String
}
