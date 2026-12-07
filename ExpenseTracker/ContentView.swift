//
//  ContentView.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 12/2/26.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        
        TabView {
            
            // Dashboard tab
            DashboardView()
                .tabItem {
                    Label("Dashboard", systemImage: "house")
                }
            
            // Add Expense tab
            AddExpenseView()
                .tabItem {
                    Label("Add Expense", systemImage: "plus.circle")
                }
            
            // Expense History tab
            ExpenseHistoryView()
                .tabItem {
                    Label("History", systemImage: "clock")
                }
        }
    }
}

#Preview {
    ContentView()
}
