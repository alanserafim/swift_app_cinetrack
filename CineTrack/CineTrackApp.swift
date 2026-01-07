//
//  CineTrackApp.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//

import SwiftUI
import CoreData

extension Color {
    // Definindo as cores baseadas na imagem (Azul Marinho Profundo em vez de Preto)
    static let brandBackground = Color(red: 0.05, green: 0.07, blue: 0.12)
    static let brandSecondary = Color(red: 0.11, green: 0.14, blue: 0.22)
    static let brandAccent = Color(red: 0.00, green: 0.48, blue: 1.00) // Azul vibrante
}

@main
struct CineTrackApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .preferredColorScheme(.dark)
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}


#Preview("Aba Principal") {
    MainTabView()
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}

