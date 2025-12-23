//
//  SwiftDataCloudKitApp.swift
//  SwiftDataCloudKit
//
//  Created by Andres Trotti on 22/12/25.
//

import SwiftUI
import SwiftData

@main
struct SwiftDataCloudKitApp: App {
   
        let manager = SwiftDataManager.shared

        var body: some Scene {
            WindowGroup {
                ContentView()
            }
            .modelContainer(for: [
                KRKMesh.self,
                Room.self, 
                StateFulEntity.self
            ])
        }

}
