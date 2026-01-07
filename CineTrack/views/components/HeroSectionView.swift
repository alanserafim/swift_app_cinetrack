//
//  HeroSectionView.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//

import SwiftUI

struct HeroSectionView: View {
    let media: Media
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            GeometryReader { geo in
                AsyncImage(url: media.fullBackdropURL) { image in
                    image.resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: geo.size.width, height: geo.size.height)
                        .clipped()
                } placeholder: {
                    Rectangle().fill(Color.brandSecondary)
                }
            }
            .frame(height: 380)
            
            LinearGradient(
                gradient: Gradient(colors: [.clear, .brandBackground.opacity(0.7), .brandBackground]),
                startPoint: .top,
                endPoint: .bottom
            )
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "star.fill")
                    Text("RECOMENDADO")
                }
                .font(.system(size: 10, weight: .black))
                .foregroundColor(.white)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.brandAccent)
                .cornerRadius(4)
                
                Text(media.displayName)
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .minimumScaleFactor(0.5) // Permite encolher mais para caber
                    .multilineTextAlignment(.leading)
                
                Text(media.overview)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .lineLimit(2)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(20)
            .padding(.trailing, 10) // Evita que o texto encoste na borda direita
        }
        .cornerRadius(16)
        .padding(.horizontal)
    }
}
