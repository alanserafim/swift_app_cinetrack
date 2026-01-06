//
//  MainTabView.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//
import SwiftUI
import CoreData

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                ExploreView()
            }
            .tabItem {
                Label("Explorar", systemImage: "popcorn.fill")
            }
            .tag(0)
            
            NavigationStack {
                AIAssistantView()
            }
            .tabItem {
                Label("Assistente IA", systemImage: "sparkles")
            }
            .tag(1)
            
            NavigationStack {
                MyLibraryView()
            }
            .tabItem {
                Label("Minha Lista", systemImage: "play.desktopchip.fill")
            }
            .tag(2)
        }
        .accentColor(.blue)
    }
}

#Preview {
    MainTabView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
