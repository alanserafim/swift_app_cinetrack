//
//  MediaDetailView.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//

import SwiftUI

struct MediaDetailView: View {
    let media: Media
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                ZStack(alignment: .bottomTrailing) {
                    AsyncImage(url: media.fullBackdropURL ?? media.fullPosterURL) { image in
                        image.resizable().aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Rectangle().fill(Color.brandSecondary)
                    }
                    .frame(height: 250)
                    .clipped()
                    
                    LinearGradient(gradient: Gradient(colors: [.clear, .brandBackground]), startPoint: .top, endPoint: .bottom)
                        .frame(height: 100)
                }
                
                VStack(alignment: .leading, spacing: 20) {
                    Text(media.displayName)
                        .font(.title)
                        .bold()
                        .foregroundColor(.white)
                        .minimumScaleFactor(0.6)
                        .lineLimit(2)
                    
                    HStack(spacing: 15) {
                        HStack {
                            Image(systemName: "star.fill").foregroundColor(.yellow)
                            Text(String(format: "%.1f", media.voteAverage))
                                .foregroundColor(.white)
                        }
                        .fontWeight(.bold)
                        
                        Text(media.mediaType == "movie" ? "FILME" : "SÉRIE")
                            .font(.caption).bold()
                            .padding(6)
                            .background(Color.brandAccent)
                            .foregroundColor(.white)
                            .cornerRadius(6)
                    }
                    
                    Text("Sinopse")
                        .font(.headline)
                        .foregroundColor(.brandAccent)
                    
                    Text(media.overview)
                        .font(.body)
                        .foregroundColor(.gray)
                        .lineSpacing(5)
                }
                .padding()
            }
        }
        .background(Color.brandBackground.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }
}
