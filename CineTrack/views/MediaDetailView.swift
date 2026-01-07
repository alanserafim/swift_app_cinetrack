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
    
    // Procura se este item já existe na base de dados pelo ID (usando %lld para Int64)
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
                AsyncImage(url: media.fullBackdropURL) { $0.resizable().aspectRatio(contentMode: .fill) }
                    placeholder: { Rectangle().fill(Color.brandSecondary) }
                .frame(height: 250).clipped()
                
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        Text(media.displayName).font(.largeTitle).bold().foregroundColor(.white)
                        Spacer()
                        Button(action: toggleFavorite) {
                            Image(systemName: isFavorite ? "bookmark.fill" : "bookmark")
                                .font(.title)
                                .foregroundColor(isFavorite ? .brandAccent : .white)
                        }
                    }
                    
                    Text(media.overview).foregroundColor(.gray).lineSpacing(4)
                    
                    Button(action: toggleFavorite) {
                        Label(isFavorite ? "Remover da Lista" : "Adicionar à Lista",
                              systemImage: isFavorite ? "trash" : "plus.circle")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(isFavorite ? Color.red.opacity(0.2) : Color.brandAccent)
                            .foregroundColor(isFavorite ? .red : .white)
                            .cornerRadius(12)
                    }
                }.padding()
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
