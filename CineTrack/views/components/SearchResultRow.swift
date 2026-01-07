//
//  SearchResultRow.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//
import SwiftUI

struct SearchResultRow: View {
    let media: Media
    var body: some View {
        HStack(spacing: 15) {
            AsyncImage(url: media.fullPosterURL) { img in
                img.resizable().aspectRatio(contentMode: .fill)
            } placeholder: {
                Color.brandSecondary
            }
            .frame(width: 60, height: 90)
            .cornerRadius(10)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(media.displayName)
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .lineLimit(1)
                
                HStack {
                    Text(media.mediaType == "movie" ? "Filme" : "Série")
                        .font(.system(size: 10))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.brandAccent.opacity(0.2))
                        .foregroundColor(.brandAccent)
                        .cornerRadius(4)
                    
                    Label(String(format: "%.1f", media.voteAverage), systemImage: "star.fill")
                        .font(.system(size: 10))
                        .foregroundColor(.yellow)
                }
                
                Text(media.overview)
                    .font(.caption2)
                    .foregroundColor(.gray)
                    .lineLimit(2)
            }
            Spacer()
        }
        .padding(.horizontal)
    }
}
