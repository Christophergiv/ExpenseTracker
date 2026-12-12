//
//  ContentView.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 11/27/26.
//

import SwiftUI

// Main view that handles navigation between screens
struct ContentView: View {

    var body: some View {

        // Creates a tab bar for navigating between different views
        TabView {

            // Dashboard tab displays the user's expense summary
            DashboardView()
                .tabItem {
                    // Sets the tab name and house icon
                    Label("Dashboard", systemImage: "house")
                }

            // Add Expense tab allows the user to add new expenses
            AddExpenseView()
                .tabItem {
                    // Sets the tab name and plus icon
                    Label("Add Expense", systemImage: "plus.circle")
                }

            // Expense History tab displays previously added expenses
            ExpenseHistoryView()
                .tabItem {
                    // Sets the tab name and clock icon
                    Label("History", systemImage: "clock")
                }
        }
    }
}

// Displays ContentView in the Xcode preview
#Preview {
    ContentView()
}
