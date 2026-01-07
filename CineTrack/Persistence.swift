//
//  Persistence.swift
//  CineTrack
//
//  Created by user280031 on 1/6/26.
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()
    let container: NSPersistentContainer
    
    init(inMemory: Bool = false) {
        // ATENÇÃO: O nome abaixo deve ser IGUAL ao nome do seu ficheiro .xcdatamodeld
        container = NSPersistentContainer(name: "CineTrack")
        
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        
        container.loadPersistentStores { (storeDescription, error) in
            if let error = error as NSError? {
                print("Erro crítico no Core Data: \(error), \(error.userInfo)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
    
    func save() {
        let context = container.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Erro ao guardar dados: \(error)")
            }
        }
    }
}

