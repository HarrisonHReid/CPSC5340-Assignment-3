//
//  CharacterViewModel.swift
//  RickAndMortyExplorer
//
//  Created by Britt.Reid on 2026-04-05.
//

import Foundation
import Combine
import SwiftUI

@MainActor
class CharacterViewModel: ObservableObject {
    // These @Published properties notify the View when data changes
    @Published var characters: [Character] = []
    @Published var isLoading = false
    
    private let apiService = APIService()
    
    func loadCharacters() async {
        isLoading = true
        do {
            self.characters = try await apiService.fetchCharacters()
        } catch {
            print("Error: \(error.localizedDescription)")
        }
        isLoading = false
    }
}
