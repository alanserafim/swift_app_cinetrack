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
    
    enum CodingKeys: String, CodingKey {
        case id, overview, title, name
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case mediaType = "media_type"
        case voteAverage = "vote_average"
    }
    
    var displayName: String {
        return title ?? name ?? "Título Desconhecido"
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

