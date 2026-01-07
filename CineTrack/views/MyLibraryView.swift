//
//  MyLibraryView.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//
import SwiftUI
import CoreData

struct MyLibraryView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \MediaEntity.title, ascending: true)],
        animation: .default)
    private var savedItems: FetchedResults<MediaEntity>
    
    var body: some View {
        ZStack {
            Color.brandBackground.ignoresSafeArea()
            
            if savedItems.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "film.stack").font(.system(size: 60)).foregroundColor(.gray)
                    Text("A sua lista está vazia").font(.headline).foregroundColor(.white)
                    Text("Guarde aqui os seus filmes favoritos.").foregroundColor(.gray)
                }
            } else {
                List {
                    ForEach(savedItems) { item in
                        // Mapeamento seguro da entidade para o modelo da View
                        let media = Media(
                            id: Int(item.id),
                            title: item.mediaType == "movie" ? item.title : nil,
                            name: item.mediaType == "tv" ? item.title : nil,
                            overview: item.overview ?? "",
                            posterPath: item.posterPath,
                            backdropPath: nil,
                            mediaType: item.mediaType,
                            voteAverage: 0.0
                        )
                        
                        NavigationLink(value: media) {
                            HStack {
                                if let path = item.posterPath, let url = URL(string: "https://image.tmdb.org/t/p/w200\(path)") {
                                    AsyncImage(url: url) { $0.resizable().aspectRatio(contentMode: .fill) }
                                        placeholder: { Color.brandSecondary }
                                    .frame(width: 50, height: 75).cornerRadius(6).clipped()
                                }
                                VStack(alignment: .leading) {
                                    Text(item.title ?? "Sem Título").foregroundColor(.white).bold()
                                    Text(item.mediaType?.uppercased() ?? "").font(.caption).foregroundColor(.gray)
                                }
                            }
                        }
                        .listRowBackground(Color.brandSecondary.opacity(0.3))
                    }
                    .onDelete(perform: deleteItems)
                }
                .scrollContentBackground(.hidden)
            }
        }
        .navigationTitle("Minha Lista")
        .navigationDestination(for: Media.self) { MediaDetailView(media: $0) }
    }
    
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            offsets.map { savedItems[$0] }.forEach(viewContext.delete)
            PersistenceController.shared.save()
        }
    }
}
