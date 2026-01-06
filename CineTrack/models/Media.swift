//
//  Media.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//
import SwiftUI

struct MediaResponse: Codable {
    let results: [Media]
}

struct Media: Codable, Identifiable {
    let id: Int
    let title: String?        // Para filmes
    let name: String?         // Para séries
    let overview: String
    let posterPath: String?
    let mediaType: String?    // "movie" ou "tv"
    let voteAverage: Double
    
    // Mapeamento de nomes de campos JSON para CamelCase do Swift
    enum CodingKeys: String, CodingKey {
        case id, overview
        case title, name
        case posterPath = "poster_path"
        case mediaType = "media_type"
        case voteAverage = "vote_average"
    }
    
    // Propriedade computada para facilitar a exibição do título independente do tipo
    var displayName: String {
        return title ?? name ?? "Título Desconhecido"
    }
    
    var fullPosterURL: URL? {
        guard let path = posterPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(path)")
    }
}

