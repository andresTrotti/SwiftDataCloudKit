//
//  RoomEditorViewModel.swift
//  SwiftDataCloudKit
//
//  Created by Andres Trotti on 22/12/25.
//


import SwiftUI
import SwiftData

@Observable
class RoomEditorViewModel {
    var room: Room
    private let dataManager = SwiftDataManager.shared
    
    init(room: Room) {
        self.room = room
        
        if room.entities == nil || room.entities?.isEmpty == true {
            let defaultEntity = StateFulEntity(name: "Dispositivo Genérico", status: "Off")
            if room.entities == nil { room.entities = [] }
            room.entities?.append(defaultEntity)
            dataManager.save()
        }
    }
    
    func toggleEntityStatus() {
        guard let firstEntity = room.entities?.first else { return }
        
        if firstEntity.status.lowercased() == "on" {
            firstEntity.status = "Off"
        } else {
            firstEntity.status = "On"
        }
        dataManager.save()
    }
    
    func save() {
        dataManager.save()
    }
}
