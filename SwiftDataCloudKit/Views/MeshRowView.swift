//
//  MeshRowView.swift
//  SwiftDataCloudKit
//
//  Created by Andres Trotti on 22/12/25.
//


import SwiftUI

import SwiftUI

struct MeshRowView: View {
    let mesh: KRKMesh
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            // Header: Título y Fecha
            HStack {
                Text(mesh.title)
                    .font(.title3)
                    .bold()
                    .foregroundStyle(.primary)
                
                Spacer()
                
                Text(mesh.createdAt.formatted(date: .numeric, time: .omitted))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Divider()
            
            // Entidad Principal de la Malla (Primera de la lista)
            if let mainEntity = mesh.entities?.first {
                HStack {
                    Image(systemName: "cpu.fill")
                        .foregroundStyle(.blue)
                    
                    VStack(alignment: .leading) {
                        Text("Main: \(mainEntity.name)")
                            .font(.system(size: 14, weight: .medium))
                        Text("Status: \(mainEntity.status)")
                            .font(.caption2)
                            .foregroundStyle(statusColor(mainEntity.status))
                    }
                }
                .padding(.vertical, 2)
            } else {
                Text("Sin Entidades")
                    .font(.caption)
                    .foregroundStyle(.red)
            }
            
            // Sección de Habitaciones (Muchos a Muchos)
            // Extraemos el array de forma segura para el ForEach
            let rooms = mesh.rooms ?? []
            
            if !rooms.isEmpty {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Habitaciones (\(rooms.count)):")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .textCase(.uppercase)
                    
                    // Usamos el array extraído 'rooms'
                    ForEach(rooms) { room in
                        HStack {
                            Image(systemName: "door.left.hand.closed")
                                .font(.caption)
                                .foregroundStyle(.gray)
                            
                            Text(room.name)
                                .font(.caption)
                            
                            Spacer()
                            
                            // Mostramos la primera entidad de la habitación si existe
                            if let firstEntity = room.entities?.first {
                                Text("\(firstEntity.name) - \(firstEntity.status)")
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(Color.gray.opacity(0.1))
                                    .cornerRadius(4)
                            }
                        }
                    }
                }
                .padding(.top, 4)
            } else {
                Text("Sin habitaciones configuradas")
                    .font(.caption)
                    .italic()
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 8)
    }
    
    func statusColor(_ status: String) -> Color {
        switch status.lowercased() {
        case "activo", "ok", "on": return .green
        case "inactivo", "error", "off": return .red
        default: return .orange
        }
    }
}
