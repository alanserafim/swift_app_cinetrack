//
//  ExploreView.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//

import SwiftUI

struct ExploreView: View {
    @State private var searchText = ""
    @State private var items: [Media] = []
    private let service = TMDBService()
    
    var body: some View {
        List(items) { item in
            HStack {
                // Carregamento de imagem assíncrona
                AsyncImage(url: item.fullPosterURL) { image in
                    image.resizable()
                         .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(width: 60, height: 90)
                .cornerRadius(8)
                
                VStack(alignment: .leading) {
                    Text(item.displayName)
                        .font(.headline)
                    Text(item.mediaType == "movie" ? "Filme" : "Série")
                        .font(.caption)
                        .padding(4)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(4)
                }
            }
        }
        .navigationTitle("Explorar")
        .searchable(text: $searchText, prompt: "Procure filmes ou séries")
        .onChange(of: searchText) { newValue in
            Task {
                if newValue.isEmpty {
                    items = (try? await service.fetchTrending()) ?? []
                } else {
                    items = (try? await service.searchMulti(query: newValue)) ?? []
                }
            }
        }
        .onAppear {
            Task {
                items = (try? await service.fetchTrending()) ?? []
            }
        }
    }
}
