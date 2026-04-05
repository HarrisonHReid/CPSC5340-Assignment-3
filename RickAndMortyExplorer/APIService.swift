//
//  APIService.swift
//  RickAndMortyExplorer
//
//  Created by Britt.Reid on 2026-04-05.
//

import Foundation

class APIService {
    func fetchCharacters() async throws -> [Character] {
        let urlString = "https://rickandmortyapi.com/api/character"
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let decodedResponse = try JSONDecoder().decode(APIResponse.self, from: data)
        return decodedResponse.results
    }
}
