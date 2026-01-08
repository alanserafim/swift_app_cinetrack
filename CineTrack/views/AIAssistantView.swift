//
//  AIAssistantView.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//
import SwiftUI

struct AIAssistantView: View {
    @State private var userPrompt = ""
    @State private var isSearching = false
    @State private var recommendedMedia: [Media] = []
    @State private var errorMessage: String?
    
    private let gemini = GeminiService()
    private let tmdb = TMDBService()
    
    var body: some View {
        VStack(spacing: 0) {
            // Lista de Resultados
            if isSearching {
                Spacer()
                ProgressView("Consultando o Oráculo...")
                    .tint(.brandAccent)
                    .foregroundColor(.white)
                Spacer()
            } else if let error = errorMessage {
                Spacer()
                Text(error).foregroundColor(.red).padding()
                Spacer()
            } else if recommendedMedia.isEmpty {
                Spacer()
                VStack(spacing: 20) {
                    Image(systemName: "sparkles").font(.system(size: 80)).foregroundColor(.brandAccent)
                    Text("O que queres ver hoje?").font(.title2).bold().foregroundColor(.white)
                    Text("Ex: 'Sugere-me séries de terror de 2025'").font(.subheadline).foregroundColor(.gray)
                }
                Spacer()
            } else {
                List(recommendedMedia) { media in
                    NavigationLink(value: media) {
                        SearchResultRow(media: media)
                    }
                    .listRowBackground(Color.brandSecondary.opacity(0.3))
                }
                .scrollContentBackground(.hidden)
            }
            
            // Campo de Input
            VStack {
                Divider().background(Color.gray.opacity(0.3))
                HStack(spacing: 12) {
                    TextField("Pergunta à IA...", text: $userPrompt)
                        .padding(12)
                        .background(Color.brandSecondary)
                        .cornerRadius(10)
                        .foregroundColor(.white)
                    
                    Button(action: askAI) {
                        Image(systemName: "sparkles")
                            .font(.title3)
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color.brandAccent)
                            .clipShape(Circle())
                    }
                    .disabled(userPrompt.isEmpty || isSearching)
                }
                .padding()
            }
            .background(Color.brandBackground)
        }
        .background(Color.brandBackground.ignoresSafeArea())
        .navigationTitle("Assistente IA")
        .navigationDestination(for: Media.self) { MediaDetailView(media: $0) }
    }
    
    private func askAI() {
        guard !userPrompt.isEmpty else { return }
        
        isSearching = true
        errorMessage = nil
        recommendedMedia = []
        
        let promptSnapshot = userPrompt
        userPrompt = ""
        
        Task {
            do {
                // 1. Obter títulos da IA
                let titles = try await gemini.getRecommendations(prompt: promptSnapshot)
                
                // 2. Buscar cada título no TMDb
                var results: [Media] = []
                for title in titles {
                    if let found = try? await tmdb.searchMulti(query: title).first {
                        results.append(found)
                    }
                }
                
                await MainActor.run {
                    self.recommendedMedia = results
                    self.isSearching = false
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = "Ups! Ocorreu um erro ao falar com a IA."
                    self.isSearching = false
                }
            }
        }
    }
}
