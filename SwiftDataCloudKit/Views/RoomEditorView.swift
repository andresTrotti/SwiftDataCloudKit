//
//  RoomEditorView.swift
//  SwiftDataCloudKit
//
//  Created by Andres Trotti on 22/12/25.
//


import SwiftUI
import SwiftData

struct RoomEditorView: View {
    @Bindable var room: Room
    @State private var newEntityName = ""
    
    var body: some View {
        Form {
            Section("Nombre de Habitación") {
                TextField("Nombre", text: $room.name)
            }
            
            Section("Dispositivos en esta habitación") {
                ForEach(room.entities ?? []) { entity in
                    HStack {
                        Text(entity.name)
                        Spacer()
                        Text(entity.status)
                            .foregroundStyle(.secondary)
                    }
                }
                
                HStack {
                    TextField("Nueva Entidad", text: $newEntityName)
                    Button("Añadir") {
                        let entity = StateFulEntity(name: newEntityName)
                        if room.entities == nil { room.entities = [] }
                        room.entities?.append(entity)
                        newEntityName = ""
                        SwiftDataManager.shared.save()
                    }
                }
            }
            
            Section("Aparece en las mallas:") {
                ForEach(room.parentMeshes ?? []) { mesh in
                    Text(mesh.title).font(.caption)
                }
            }
        }
        .navigationTitle(room.name)
    }
}
