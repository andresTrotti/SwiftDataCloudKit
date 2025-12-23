//
//  ContentView 2.swift
//  SwiftDataCloudKit
//
//  Created by Andres Trotti on 22/12/25.
//



import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var viewModel = PresentationViewModel()
    @State private var showingCreateAlert = false
    @State private var newMeshName = ""
    
        @State private var isSyncing = false
    func triggerSync() {
            
            isSyncing = true
            
        
            Task {
                // Llamamos al Singleton para que guarde y despierte a CloudKit
                SwiftDataManager.shared.forceSave()
                
            
                try? await Task.sleep(nanoseconds: 2 * 1_000_000_000) // 2 segundos
                
             
                await MainActor.run {
                    isSyncing = false
                }
            }
        }
    
    var body: some View {
        NavigationStack {
            List {
                if viewModel.meshes.isEmpty {
                    ContentUnavailableView("No hay Meshes", systemImage: "square.stack.3d.up.slash", description: Text("Toca el + para crear una nueva malla."))
                } else {
                    ForEach(viewModel.meshes) { mesh in
                        NavigationLink {
                            EditMeshView(mesh: mesh)
                        } label: {
                            MeshRowView(mesh: mesh)
                        }
                    }
                    .onDelete { indexSet in
                        indexSet.forEach { index in
                            viewModel.deleteMesh(viewModel.meshes[index])
                        }
                    }
                }
            }
            .listStyle(.insetGrouped) 
            .navigationTitle("Dashboard KRK")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: {
                        newMeshName = ""
                        showingCreateAlert = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
                ToolbarItem(placement: .topBarLeading) {
                                    Button(action: triggerSync) {
                                        Image(systemName: "arrow.triangle.2.circlepath")
                                            // Si está sincronizando, lo hacemos girar
                                            .symbolEffect(.bounce, value: isSyncing)
                                            .foregroundStyle(isSyncing ? .blue : .primary)
                                    }
                                    .disabled(isSyncing) // Evitar doble toque
                                }
            }
            .alert("Nueva Mesh", isPresented: $showingCreateAlert) {
                TextField("Nombre de la malla", text: $newMeshName)
                Button("Cancelar", role: .cancel) { }
                Button("Crear") {
                    if !newMeshName.isEmpty {
                        viewModel.createNewMesh(title: newMeshName)
                    }
                }
            }
            .onAppear {
                viewModel.fetchData()
            }
        }
    }
}
