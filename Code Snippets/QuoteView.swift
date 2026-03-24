// Code Snippets/QuoteView.swift
// Quote View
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
// MARK: ║    QuoteView.swift     ║
// MARK: ╚════════════════════════╝

struct Quote: Decodable {
    // Eindeutige ID vom Quote Datensatz
    let id: Int?
    // Zitat Text aus der API
    let quote: String?
    // Autor Name aus der API
    let author: String?
}

// MARK: ╔═══[ TASK 2.1 | #410 – API Call integrieren ]══════════════════╗
// MARK: ║ Quote API abrufen, Ergebnis ausgeben und per Modifier starten ║
// MARK: ╚═══════════════════════════════════════════════════════════════╝

struct QuoteView: View {
    var body: some View {
        // Einfache Platzhalter Ansicht
        Text("QuoteView")
            .task {
                // Ruft den API Test beim Laden der View auf
                fetchQuote()
            }
    }

    func getQuoteFromAPI() async throws -> Quote? {
        // Ziel URL der Quotes API
        let url = URL(string: "https://api.syntax-institut.de/quotes")!
        // Lädt Daten asynchron von der API
        let (data, _) = try await URLSession.shared.data(from: url)
        // Decodiert das API Array in Quote Modelle
        let result = try JSONDecoder().decode([Quote].self, from: data)

        // Liefert das erste Element als optionales Quote zurück
        return result.first
    }

    func fetchQuote() {
        // Kapselt den async Call in einem Task
        Task {
            do {
                // Holt ein Quote über die API Funktion
                let quote = try await getQuoteFromAPI()
                // Gibt das Ergebnis in der Konsole aus
                print(quote as Any)
            } catch {
                // Gibt mögliche Fehler in der Konsole aus
                print(error)
            }
        }
    }
}
