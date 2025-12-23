//
//  Models.swift
//  SwiftDataCloudKit
//
//  Created by Andres Trotti on 22/12/25.
//

import SwiftData
import Foundation

@Model
class KRKMesh {
    var title: String = "Mi Malla"
    var createdAt: Date = Date()

  
    @Relationship(inverse: \Room.parentMeshes)
    var rooms: [Room]? = []
    

    @Relationship(deleteRule: .cascade, inverse: \StateFulEntity.parentMesh)
    var entities: [StateFulEntity]? = []
    
    init(title: String = "Mi Malla", rooms: [Room] = [], entities: [StateFulEntity] = []) {
        self.title = title
        self.rooms = rooms
        self.entities = entities
    }
}

@Model
class Room {
    var name: String = "Room"

    @Relationship(deleteRule: .cascade, inverse: \StateFulEntity.parentRoom)
    var entities: [StateFulEntity]? = []
    
   
    var parentMeshes: [KRKMesh]? = []

    init(name: String, entities: [StateFulEntity] = []) {
        self.name = name
        self.entities = entities
        self.parentMeshes = []
    }
}

@Model
class StateFulEntity {
    var name: String = "Entidad Nueva"
    var status: String = "Activo"
    
 
    var parentRoom: Room?
    var parentMesh: KRKMesh?
    
    init(name: String = "Entidad Nueva", status: String = "Activo") {
        self.name = name
        self.status = status
    }
}
