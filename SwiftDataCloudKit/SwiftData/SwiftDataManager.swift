//
//  SwiftDataManager.swift
//  SwiftDataCloudKit
//
//  Created by Andres Trotti on 22/12/25.
//


import SwiftData
import SwiftUI

@MainActor
class SwiftDataManager {

    // aqui creamos la copia de la clase... es como un delagado
    static let shared = SwiftDataManager()
    
    let container: ModelContainer
    
    var context: ModelContext {
        return container.mainContext
    }
    
    private init() {
        do {
            let schema = Schema([
                KRKMesh.self,
                StateFulEntity.self,
                Room.self
            ])
            
            let modelConfiguration = ModelConfiguration(
                schema: schema,
                isStoredInMemoryOnly: false,
                allowsSave: true, 
                cloudKitDatabase: .private("iCloud.com.snapcompany.SwiftDataCloudKit")
            )

            self.container = try ModelContainer(for: schema, configurations: modelConfiguration)
        } catch {
            fatalError("Error crítico al inicializar SwiftData: \(error)")
        }
    }
    
    // Para forzar un guardado aunque en teoria se guarda automaticamente
    func save() {
        do {
            try context.save()
        } catch {
            print("Error al guardar contexto: \(error)")
        }
    }
    
    func forceSave() {
        // Si hay cambios pendientes guárdalos 
        if context.hasChanges {
            do {
                try context.save()
                print("Subida a iCloud forzada (Save explícito)")
            } catch {
                print("Error al forzar guardado: \(error)")
            }
        } else {
            try? context.save()
            print("Ping a iCloud enviado")
        }
    }
}
