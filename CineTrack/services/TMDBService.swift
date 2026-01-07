//
//  TMDBService.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//
import SwiftUI

class TMDBService {
    // IMPORTANTE: Insira sua chave aqui após criar conta no TMDb
    private let apiKey = "3b64981e06d0fc1f6980ef1817b9601f"
    private let baseURL = "https://api.themoviedb.org/3"
    private let apiToken = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIzYjY0OTgxZTA2ZDBmYzFmNjk4MGVmMTgxN2I5NjAxZiIsIm5iZiI6MTc2NzQ4NTUyOS4xMTUsInN1YiI6IjY5NTliMDU5NDA3MzNlZjZhMWNiZGY4NyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.ZGfZDZJAApz2f_kOd1Ygqn7oiblg9BsFqj_W8_zB90k"
    
    func searchMulti(query: String) async throws -> [Media] {
        guard !apiKey.isEmpty else {
            print("Erro: API Key não configurada.")
            return []
        }
        
        // Codifica o texto de busca para ser seguro numa URL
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

