//
//  DashboardView.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 12/3/26.
//

import SwiftUI
import SwiftData
import Charts

struct DashboardView: View {
    
    @Query private var expenses: [Expense]
    
    private let categories = [
        "Food",
        "Housing",
        "Transportation",
        "Utilities",
        "Other"
    ]
    
    private var monthlyExpenses: [Expense] {
        expenses.filter { expense in
            Calendar.current.isDate(
                expense.date,
                equalTo: Date(),
                toGranularity: .month
            )
        }
    }
    
    private func spendingForCategory(_ category: String) -> Double {
        monthlyExpenses
            .filter { expense in
                expense.category == category
            }
            .reduce(0) { total, expense in
                total + expense.amount
            }
    }
    
    private var categoryTotals: [Double] {
        categories.map { category in
            spendingForCategory(category)
        }
    }
    
    private var totalMonthlySpending: Double {
        monthlyExpenses.reduce(0) { total, expense in
            total + expense.amount
        }
    }
    
    private func categoryColor(_ category: String) -> Color {
        switch category {
        case "Food":
            return .orange
        case "Housing":
            return .blue
        case "Transportation":
            return .purple
        case "Utilities":
            return .green
        default:
            return .gray
        }
    }
    
    private var highestSpendingCategory: String? {
        guard totalMonthlySpending > 0 else {
            return nil
        }

        return categories.max { first, second in
            spendingForCategory(first) < spendingForCategory(second)
        }
    }
    
    var body: some View {
        
        NavigationStack {

            // Main dashboard layout
            VStack(alignment: .leading, spacing: 20) {
                
                Text(Date(), format: .dateTime.month(.wide).year())
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                // Monthly spending card
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("Monthly Spending")
                            .font(.headline)

                        Spacer()

                        Image(systemName: "wallet.pass")
                            .font(.title2)
                    }

                    Text(totalMonthlySpending, format: .currency(code: "USD"))
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("\(monthlyExpenses.count) expenses this month")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
                .foregroundStyle(.white)
                .background(Color(red: 0.10, green: 0.24, blue: 0.21))
                .cornerRadius(20)
                
                Text("Spending by Category")
                    .font(.headline)

                Chart(categories, id: \.self) { category in
                    BarMark(
                        x: .value("Amount", spendingForCategory(category)),
                        y: .value("Category", category)
                    )
                    .foregroundStyle(categoryColor(category))
                    .cornerRadius(5)
                }
                .frame(height: 250)
                .id(categoryTotals)
                
                if let category = highestSpendingCategory {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Highest Spending Category")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        HStack {
                            Circle()
                                .fill(categoryColor(category))
                                .frame(width: 12, height: 12)

                            Text(category)
                                .fontWeight(.semibold)

                            Spacer()

                            Text(spendingForCategory(category),
                                 format: .currency(code: "USD"))
                                .fontWeight(.bold)
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(15)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("Dashboard")
        }
    }
}

#Preview {
    DashboardView()
        .modelContainer(for: Expense.self, inMemory: true)
}
