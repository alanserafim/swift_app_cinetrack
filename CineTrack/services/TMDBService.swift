//
//  TMDBService.swift
//  CineTrack

import SwiftUI

class TMDBService {

    private let apiKey = "API_KEY"
    private let baseURL = "https://api.themoviedb.org/3"
    
        guard !apiKey.isEmpty else {
            print("Erro: API Key não configurada.")
            return []
        }
        
        guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "\(baseURL)/search/multi?api_key=\(apiKey)&query=\(encodedQuery)&language=pt-BR") else {
            return []
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let decodedResponse = try JSONDecoder().decode(MediaResponse.self, from: data)
        
        return decodedResponse.results
    }
    
    func fetchTrending() async throws -> [Media] {
        guard !apiKey.isEmpty else { return [] }
        
        let url = URL(string: "\(baseURL)/trending/all/week?api_key=\(apiKey)&language=pt-BR")!
        let (data, _) = try await URLSession.shared.data(from: url)
        let decodedResponse = try JSONDecoder().decode(MediaResponse.self, from: data)
        
        return decodedResponse.results
    }
    
    func fetchPopular(type: String) async throws -> [Media] {
            guard !apiKey.isEmpty else { return [] }
            let url = URL(string: "\(baseURL)/\(type)/popular?api_key=\(apiKey)&language=pt-BR")!
            let (data, _) = try await URLSession.shared.data(from: url)
            return try JSONDecoder().decode(MediaResponse.self, from: data).results
        }
}

