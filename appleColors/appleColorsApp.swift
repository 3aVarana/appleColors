//
//  appleColorsApp.swift
//  appleColors
//
//  Created by Victor Arana on 3/24/26.
//

import SwiftUI
import CoreData

@main
struct appleColorsApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
