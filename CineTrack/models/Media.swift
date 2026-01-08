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

struct Media: Codable, Identifiable, Hashable {
    let id: Int
    let title: String?
    let name: String?
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let mediaType: String?
    let voteAverage: Double
    let releaseDate: String?      // Para filmes
    let firstAirDate: String?    // Para séries
    
    enum CodingKeys: String, CodingKey {
        case id, overview, title, name
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case mediaType = "media_type"
        case voteAverage = "vote_average"
        case releaseDate = "release_date"
        case firstAirDate = "first_air_date"
    }
    
    var displayName: String { title ?? name ?? "Título Desconhecido" }
    
    var releaseYear: String {
        let date = releaseDate ?? firstAirDate ?? ""
        return String(date.prefix(4))
    }
    
    var fullPosterURL: URL? {
        guard let path = posterPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(path)")
    }
    
    var fullBackdropURL: URL? {
        guard let path = backdropPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w780\(path)")
    }
}
