//
//  PresentationViewModel.swift
//  SwiftDataCloudKit
//
//  Created by Andres Trotti on 22/12/25.
//


import SwiftUI
import SwiftData

@Observable
class PresentationViewModel {
    var meshes: [KRKMesh] = []
    
    // Acceso al Singleton
    private let dataManager = SwiftDataManager.shared
    
    func fetchData() {
        // Ordenamos por fecha de creación para que los nuevos salgan al final (o al inicio si inviertes el orden)
        let descriptor = FetchDescriptor<KRKMesh>(sortBy: [SortDescriptor(\.createdAt)])
        
        do {
            meshes = try dataManager.context.fetch(descriptor)
        } catch {
            print("Error al recuperar datos: \(error)")
        }
    }
    
    
    func createNewMesh(title: String) {
            let newMesh = KRKMesh(title: title)
            dataManager.context.insert(newMesh)
            dataManager.save()
        }
        
        func deleteMesh(_ mesh: KRKMesh) {
            dataManager.context.delete(mesh)
            dataManager.save()
        }
        
        func deleteRoom(_ room: Room) {
            dataManager.context.delete(room)
            dataManager.save()
        }
    
    
}
