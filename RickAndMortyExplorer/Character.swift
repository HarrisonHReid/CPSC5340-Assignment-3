//
//  Character.swift
//  RickAndMortyExplorer
//
//  Created by Britt.Reid on 2026-04-05.
//

import Foundation

struct APIResponse: Codable {
    let results: [Character]
}

struct Character: Codable, Identifiable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let gender: String
    let image: String
}
