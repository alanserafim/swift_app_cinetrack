//
//  ExploreView.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//

import SwiftUI


struct ExploreView: View {
    @State private var searchText = ""
    @State private var trending: [Media] = []
    @State private var popularMovies: [Media] = []
    @State private var popularTV: [Media] = []
    @State private var searchResults: [Media] = []
    @State private var isLoading = false
    
    private let service = TMDBService()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                if !searchText.isEmpty {
                    // Busca refinada para respeitar larguras
                    LazyVStack(alignment: .leading, spacing: 15) {
                        Text("Resultados para '\(searchText)'")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.horizontal)
                        
                        ForEach(searchResults) { media in
                            NavigationLink(value: media) {
                                SearchResultRow(media: media)
                            }
                        }
                    }
                    .padding(.top)
                } else {
                    // Layout Principal
                    VStack(spacing: 30) {
                        if let featured = trending.first {
                            NavigationLink(value: featured) {
                                HeroSectionView(media: featured)
                            }
                        }
                        
                        MediaShelf(title: "Filmes em Destaque", items: popularMovies, icon: "film.fill")
                        MediaShelf(title: "Séries para Você", items: popularTV, icon: "tv.fill")
                        MediaShelf(title: "Bombando na Semana", items: Array(trending.dropFirst()), icon: "flame.fill")
                    }
                }
            }
            .padding(.bottom, 30)
        }
        .background(Color.brandBackground.ignoresSafeArea())
        .navigationTitle("Explorar")
        .searchable(text: $searchText, prompt: "Procurar no CineTrack")
        .navigationDestination(for: Media.self) { media in
            MediaDetailView(media: media)
        }
        .onAppear { loadContent() }
        .onChange(of: searchText) { newValue in
            performSearch(query: newValue)
        }
        .refreshable { loadContent() }
    }
    
    private func loadContent() {
        Task {
            isLoading = true
            async let trendingData = service.fetchTrending()
            async let moviesData = service.fetchPopular(type: "movie")
            async let tvData = service.fetchPopular(type: "tv")
            
            trending = (try? await trendingData) ?? []
            popularMovies = (try? await moviesData) ?? []
            popularTV = (try? await tvData) ?? []
            isLoading = false
        }
    }
    
    private func performSearch(query: String) {
        Task {
            if !query.isEmpty {
                searchResults = (try? await service.searchMulti(query: query)) ?? []
            }
        }
    }
}
