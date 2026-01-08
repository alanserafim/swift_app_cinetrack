//
//  MainTabView.swift
//  CineTrack

import SwiftUI
import CoreData


struct MainTabView: View {
    init() {
        // Estilização da TabBar para usar o fundo azul marinho profundo
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(.brandBackground)
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        TabView {
            NavigationStack {
                ExploreView()
            }
            .tabItem { Label("Explorar", systemImage: "house.fill") }
            
            NavigationStack {
                AIAssistantView()
            }
            .tabItem { Label("Assistente IA", systemImage: "sparkles") }
            
            NavigationStack {
                MyLibraryView()
            }
            .tabItem { Label("Minha Lista", systemImage: "bookmark.fill") }
        }
        .accentColor(.brandAccent)
    }
}


