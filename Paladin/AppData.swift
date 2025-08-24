//
//  AppData.swift
//  Paladin
//
//  Created by Hugo Johnson on 24/8/2025.
//

import SwiftUI
import Combine

// Type returned from server
struct ServerResult: Codable {
    let fact: String
    let length: Int
}

// Fetch function
func fetchFromServer() async throws -> ServerResult {
    let url = URL(string: "https://catfact.ninja/fact")!
    let (data, response) = try await URLSession.shared.data(from: url)
    
    // Optional: check HTTP status
    if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
        throw URLError(.badServerResponse)
    }
    
    let result = try JSONDecoder().decode(ServerResult.self, from: data)
    return result
}


@MainActor
class AppData: ObservableObject {
    @Published var serverResult: ServerResult? = nil
    @Published var isLoading = false
    @Published var error: Error? = nil

    func fetchData() async {
        isLoading = true
        do {
            let result = try await fetchFromServer()
            self.serverResult = result
            self.isLoading = false
        } catch {
            self.error = error
            self.isLoading = false
        }
    }
}

