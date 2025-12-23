//
//  EditMeshView.swift
//  SwiftDataCloudKit
//
//  Created by Andres Trotti on 22/12/25.
//

import SwiftUI
import SwiftData

struct EditMeshView: View {
    @State var viewModel: EditorViewModel
    @State private var showingLinkSheet = false
    
    // El @Query se queda aquí, pero no lo filtramos dentro del body
    @Query(sort: \Room.name) private var allSystemRooms: [Room]
    
    init(mesh: KRKMesh) {
        self._viewModel = State(initialValue: EditorViewModel(mesh: mesh))
    }
    
    // MEJORA 1: Extraer la lógica de filtrado fuera del body
    private var availableRooms: [Room] {
        let linkedIds = Set(viewModel.selectedMesh.rooms?.map { $0.persistentModelID } ?? [])
        return allSystemRooms.filter { !linkedIds.contains($0.persistentModelID) }
    }
    
    var body: some View {
        Form {
            Section("Detalles") {
                TextField("Título", text: $viewModel.selectedMesh.title)
            }
            
            Section("Habitaciones Vinculadas") {
                linkedRoomsList
            }
            
            Section("Acciones") {
                Button("Crear Nueva Habitación") {
                    viewModel.addNewRoom(name: "Nueva \(Int.random(in: 100...999))")
                }
                
                Button(action: { showingLinkSheet = true }) {
                    Label("Vincular Habitación Existente", systemImage: "link")
                }
            }
        }
        .navigationTitle("Editor")
        // MEJORA 2: Un solo .sheet centralizado
        .sheet(isPresented: $showingLinkSheet) {
            linkRoomSheet
        }
       
    }
    
    // MEJORA 3: Sub-vistas para reducir la carga del compilador
    private var linkedRoomsList: some View {
        ForEach(viewModel.selectedMesh.rooms ?? []) { room in
            NavigationLink {
                RoomEditorView(room: room)
            } label: {
                HStack {
                    Text(room.name)
                    Spacer()
                    if let parents = room.parentMeshes, parents.count > 1 {
                        Image(systemName: "person.2.fill")
                            .font(.caption)
                            .foregroundStyle(.blue)
                    }
                }
            }
        }
    }
    
    private var linkRoomSheet: some View {
        NavigationStack {
            List {
                if availableRooms.isEmpty {
                    Text("No hay otras habitaciones disponibles.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(availableRooms) { room in
                        Button {
                            viewModel.linkExistingRoom(room)
                            showingLinkSheet = false
                        } label: {
                            HStack {
                                Text(room.name)
                                Spacer()
                                Image(systemName: "plus.circle")
                            }
                        }
                    }
                }
            }
            .navigationTitle("Seleccionar Habitación")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { showingLinkSheet = false }
                }
            }
        }
        .presentationDetents([.medium])
    }
}
