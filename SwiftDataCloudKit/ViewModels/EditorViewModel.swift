//
//  EditorViewModel.swift
//  SwiftDataCloudKit
//
//  Created by Andres Trotti on 22/12/25.
//


import SwiftUI
import SwiftData

@Observable
class EditorViewModel {
    var selectedMesh: KRKMesh
    var availableRoomsToLink: [Room] = []
    private let dataManager = SwiftDataManager.shared
    
    init(mesh: KRKMesh) {
        self.selectedMesh = mesh
    }
    
    // Crear habitación nueva y conectarla a esta malla
    func addNewRoom(name: String) {
        let newRoom = Room(name: name)
        // CloudKit prefiere que la relación se establezca de inmediato
        if selectedMesh.rooms == nil { selectedMesh.rooms = [] }
        selectedMesh.rooms?.append(newRoom)
        dataManager.save()
    }
    
    // Vincular una habitación que ya existe en la base de datos
    func linkExistingRoom(_ room: Room) {
        if let rooms = selectedMesh.rooms, rooms.contains(room) { return }
        selectedMesh.rooms?.append(room)
        dataManager.save()
    }
    
    // Carga manual de habitaciones para el selector
    func fetchAvailableRooms() {
        let descriptor = FetchDescriptor<Room>(sortBy: [SortDescriptor(\.name)])
        if let allRooms = try? dataManager.context.fetch(descriptor) {
            let currentIds = selectedMesh.rooms?.map { $0.persistentModelID } ?? []
            self.availableRoomsToLink = allRooms.filter { !currentIds.contains($0.persistentModelID) }
        }
    }
    
    func addEntityToMesh(name: String) {
        let entity = StateFulEntity(name: name)
        if selectedMesh.entities == nil { selectedMesh.entities = [] }
        selectedMesh.entities?.append(entity)
        dataManager.save()
    }
}
