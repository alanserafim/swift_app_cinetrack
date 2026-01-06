//
//  CineTrackApp.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//

import SwiftUI
import CoreData

@main
struct CineTrackApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
