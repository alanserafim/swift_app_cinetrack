//
//  MediaCard.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//
import SwiftUI

struct MediaCard: View {
    let media: Media
    
    var body: some View {
        VStack(alignment: .leading) {
            AsyncImage(url: media.fullPosterURL) { image in
                image.resizable().aspectRatio(contentMode: .fill)
            } placeholder: {
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.brandSecondary)
            }
            .frame(width: 140, height: 210)
            .cornerRadius(15)
            
            Text(media.displayName)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.white)
                .lineLimit(1)
                .padding(.top, 5)
            
            HStack {
                Text(media.mediaType == "movie" ? "Filme" : "Série")
                    .font(.caption2)
                    .foregroundColor(.brandAccent)
                Spacer()
                if media.voteAverage > 0 {
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 8))
                        Text(String(format: "%.1f", media.voteAverage))
                            .font(.system(size: 10, weight: .bold))
                    }
                    .foregroundColor(.yellow)
                }
            }
        }
        .frame(width: 140)
    }
}
