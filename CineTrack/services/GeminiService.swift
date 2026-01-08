//
//  GeminiService.swift
//  CineTrack
//
//  Created by user280031 on 1/7/26.
//
import SwiftUI
import CoreData

class GeminiService {
    private let apiKey = "AIzaSyABK-y19W1hSzYerSgNNCGHk9L0pt_fuKg" // Chave fornecida pelo ambiente
    private let model = "gemini-2.5-flash-preview-09-2025"
    
    func getRecommendations(prompt: String) async throws -> [String] {
        let urlString = "https://generativelanguage.googleapis.com/v1beta/models/\(model):generateContent?key=\(apiKey)"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }
        
        let systemPrompt = "Você é um especialista em cinema. Responda apenas com um objeto JSON contendo uma chave 'recommendations' que é um array de strings com os nomes exatos de filmes ou séries. Não inclua conversas ou explicações."
        
        let payload: [String: Any] = [
            "contents": [[
                "parts": [["text": prompt]]
            ]],
            "systemInstruction": [
                "parts": [["text": systemPrompt]]
            ],
            "generationConfig": [
                "responseMimeType": "application/json"
            ]
        ]
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONSerialization.data(withJSONObject: payload)
        
        // Implementação de Exponential Backoff para retentativas
        var lastError: Error?
        for attempt in 0..<5 {
            do {
                let (data, response) = try await URLSession.shared.data(for: request)
                guard (response as? HTTPURLResponse)?.statusCode == 200 else {
                    throw URLError(.badServerResponse)
                }
                
                let result = try JSONDecoder().decode(GeminiResponse.self, from: data)
                if let jsonString = result.candidates.first?.content.parts.first?.text,
                   let jsonData = jsonString.data(using: .utf8) {
                    let decoded = try JSONDecoder().decode(AIRecommendationList.self, from: jsonData)
                    return decoded.recommendations
                }
            } catch {
                lastError = error
                let delay = pow(2.0, Double(attempt))
                try await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))
            }
        }
        throw lastError ?? URLError(.unknown)
    }
}

struct GeminiResponse: Codable {
    struct Candidate: Codable {
        struct Content: Codable {
            struct Part: Codable {
                let text: String
            }
            let parts: [Part]
        }
        let content: Content
    }
    let candidates: [Candidate]
}
