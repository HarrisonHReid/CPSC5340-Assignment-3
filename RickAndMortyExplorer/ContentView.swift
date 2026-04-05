//
//  ContentView.swift
//  RickAndMortyExplorer
//
//  Created by Britt.Reid on 2026-04-05.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CharacterViewModel()
    
    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading && viewModel.characters.isEmpty {
                    ProgressView("Loading Characters...")
                } else {
                    List(viewModel.characters) { character in
                        NavigationLink(destination: CharacterDetailView(character: character)) {
                            CharacterRow(character: character)
                        }
                    }
                }
            }
            .navigationTitle("Rick & Morty")
            .task {
                await viewModel.loadCharacters()
            }
        }
    }
}

// A helper view for the list row
struct CharacterRow: View {
    let character: Character
    
    var body: some View {
        HStack {
            AsyncImage(url: URL(string: character.image)) { image in
                image.resizable()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 60, height: 60)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            
            VStack(alignment: .leading) {
                Text(character.name)
                    .font(.headline)
                Text(character.species)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
}

// The Detail View
struct CharacterDetailView: View {
    let character: Character
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                AsyncImage(url: URL(string: character.image)) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView()
                }
                .aspectRatio(contentMode: .fit)
                .frame(maxWidth: 300)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .shadow(radius: 10)
                
                VStack(alignment: .leading, spacing: 15) {
                    Text(character.name)
                        .font(.system(size: 32, weight: .bold))
                    
                    Divider()
                    
                    DetailItem(label: "Status", value: character.status)
                    DetailItem(label: "Species", value: character.species)
                    DetailItem(label: "Gender", value: character.gender)
                }
                .padding()
                
                Spacer()
            }
        }
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// UI Helper for detail rows
struct DetailItem: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text("\(label):").bold()
            Text(value)
        }
        .font(.title3)
    }
}
