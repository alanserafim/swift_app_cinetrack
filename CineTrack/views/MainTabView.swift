//
//  MainTabView.swift
//  CineTrack

import SwiftUI
import CoreData

struct MainTabView: View {
    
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


