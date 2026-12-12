//
//  ExpenseTrackerApp.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 11/27/26.
//

import SwiftUI
import SwiftData

// Marks this struct as the main entry point of the application
@main
struct ExpenseTrackerApp: App {

    // Creates a shared SwiftData container for storing expenses
    var sharedModelContainer: ModelContainer = {

        // Defines the data model used by the application
        let schema = Schema([
            Expense.self,
        ])

        // Configures SwiftData to permanently store data on the device
        // Setting isStoredInMemoryOnly to false allows data to persist
        // even after the application is closed
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        // Attempts to create the model container
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {

            // Terminates the application if the container cannot be created
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    // Defines the main scene of the application
    var body: some Scene {

        // Displays ContentView when the application launches
        WindowGroup {
            ContentView()
        }

        // Makes the shared model container available to the application's views
        .modelContainer(sharedModelContainer)
    }
}
