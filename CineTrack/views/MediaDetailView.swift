//
//  MediaDetailView.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//

import SwiftUI
import CoreData

struct MediaDetailView: View {
    let media: Media
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest var favorites: FetchedResults<MediaEntity>
    
    init(media: Media) {
        self.media = media
        _favorites = FetchRequest<MediaEntity>(
            sortDescriptors: [],
            predicate: NSPredicate(format: "id == %lld", Int64(media.id))
        )
    }
    
    var isFavorite: Bool { !favorites.isEmpty }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                // FALLBACK: Se não houver backdropPath salvo, usa o posterURL como fundo
                AsyncImage(url: media.fullBackdropURL ?? media.fullPosterURL) { $0.resizable().aspectRatio(contentMode: .fit) }
                    placeholder: { Rectangle().fill(Color.brandSecondary) }
                .frame(height: 280).clipped()
                
                VStack(alignment: .leading, spacing: 20) {
                    // Título e Botão de Favorito
                    HStack(alignment: .top) {
                        Text(media.displayName)
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.white)
                            .multilineTextAlignment(.leading)
                        
                        Spacer()
                        
                        Button(action: toggleFavorite) {
                            Image(systemName: isFavorite ? "bookmark.fill" : "bookmark")
                                .font(.title)
                                .foregroundColor(isFavorite ? .brandAccent : .white)
                                .padding(10)
                                .background(Color.white.opacity(0.1))
                                .clipShape(Circle())
                        }
                    }
                    
                    // BARRA DE INFORMAÇÕES: Ano, Nota, Tipo
                    HStack(spacing: 15) {
                        if !media.releaseYear.isEmpty {
                            Label(media.releaseYear, systemImage: "calendar")
                        }
                        
                        if media.voteAverage > 0 {
                            Label(String(format: "%.1f", media.voteAverage), systemImage: "star.fill")
                                .foregroundColor(.yellow)
                        }
                        
                        Text(media.mediaType == "movie" ? "FILME" : "SÉRIE")
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.brandAccent.opacity(0.2))
                            .foregroundColor(.brandAccent)
                            .cornerRadius(4)
                    }
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    
                    Divider().background(Color.gray.opacity(0.3))
                    
                    // Sinopse
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Sinopse")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        Text(media.overview)
                            .foregroundColor(.gray)
                            .lineSpacing(6)
                    }
                    
                    Spacer(minLength: 30)
                    
                    // Botão de Ação Principal
                    Button(action: toggleFavorite) {
                        Label(isFavorite ? "Remover da Minha Lista" : "Adicionar à Minha Lista",
                              systemImage: isFavorite ? "trash" : "plus.circle")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(isFavorite ? Color.red.opacity(0.2) : Color.brandAccent)
                            .foregroundColor(isFavorite ? .red : .white)
                            .cornerRadius(12)
                    }
                }.padding(20)
            }
        }
        .background(Color.brandBackground.ignoresSafeArea())
    }
    
    private func toggleFavorite() {
        if isFavorite {
            for item in favorites { viewContext.delete(item) }
        } else {
            let newEntity = MediaEntity(context: viewContext)
            newEntity.id = Int64(media.id)
            newEntity.title = media.displayName
            newEntity.mediaType = media.mediaType
            newEntity.posterPath = media.posterPath
            newEntity.overview = media.overview
        }
        PersistenceController.shared.save()
    }
}
