//
//  DashboardView.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 11/27/26.
//

import SwiftUI
import SwiftData
import Charts

struct DashboardView: View {

    // Retrieves all saved expenses from SwiftData
    @Query private var expenses: [Expense]

    // List of available expense categories
    private let categories = [
        "Food",
        "Housing",
        "Transportation",
        "Utilities",
        "Other"
    ]

    // Filters expenses to only include the current month
    private var monthlyExpenses: [Expense] {
        expenses.filter { expense in
            Calendar.current.isDate(
                expense.date,
                equalTo: Date(),
                toGranularity: .month
            )
        }
    }

    // Calculates the total monthly spending for a specific category
    private func spendingForCategory(_ category: String) -> Double {
        monthlyExpenses

            // Finds expenses that match the selected category
            .filter { expense in
                expense.category == category
            }

            // Adds together the amount of each matching expense
            .reduce(0) { total, expense in
                total + expense.amount
            }
    }

    // Creates an array containing the total spending for each category
    private var categoryTotals: [Double] {
        categories.map { category in
            spendingForCategory(category)
        }
    }

    // Calculates the total amount spent during the current month
    private var totalMonthlySpending: Double {
        monthlyExpenses.reduce(0) { total, expense in
            total + expense.amount
        }
    }

    // Assigns a different color to each expense category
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

    // Determines which category has the highest monthly spending
    private var highestSpendingCategory: String? {

        // Returns nil if the user has no monthly spending
        guard totalMonthlySpending > 0 else {
            return nil
        }

        // Compares category totals and returns the highest one
        return categories.max { first, second in
            spendingForCategory(first) < spendingForCategory(second)
        }
    }

    var body: some View {
        NavigationStack {

            // Main dashboard layout
            VStack(alignment: .leading, spacing: 20) {

                // Displays the current month and year
                Text(Date(), format: .dateTime.month(.wide).year())
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                // Monthly spending card
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("Monthly Spending")
                            .font(.headline)

                        Spacer()

                        // Displays a wallet icon
                        Image(systemName: "wallet.pass")
                            .font(.title2)
                    }

                    // Displays total monthly spending in US dollars
                    Text(totalMonthlySpending, format: .currency(code: "USD"))
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    // Displays the number of expenses added this month
                    Text("\(monthlyExpenses.count) expenses this month")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                }

                // Styles the monthly spending card
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
                .foregroundStyle(.white)
                .background(Color(red: 0.10, green: 0.24, blue: 0.21))
                .cornerRadius(20)

                Text("Spending by Category")
                    .font(.headline)

                // Creates a horizontal bar chart for each category
                Chart(categories, id: \.self) { category in
                    BarMark(

                        // X-axis represents the amount spent
                        x: .value("Amount", spendingForCategory(category)),

                        // Y-axis represents the expense category
                        y: .value("Category", category)
                    )

                    // Applies the corresponding category color
                    .foregroundStyle(categoryColor(category))
                    .cornerRadius(5)
                }
                .frame(height: 250)

                // Recreates the chart when category totals change
                .id(categoryTotals)

                // Displays the highest spending category if one exists
                if let category = highestSpendingCategory {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Highest Spending Category")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        HStack {

                            // Displays a colored circle matching the category
                            Circle()
                                .fill(categoryColor(category))
                                .frame(width: 12, height: 12)

                            // Displays the category name
                            Text(category)
                                .fontWeight(.semibold)

                            Spacer()

                            // Displays the total amount spent in this category
                            Text(spendingForCategory(category),
                                 format: .currency(code: "USD"))
                                .fontWeight(.bold)
                        }
                    }

                    // Styles the highest spending category card
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(15)
                }

                // Pushes the dashboard content toward the top
                Spacer()
            }
            .padding()
            .navigationTitle("Dashboard")
        }
    }
}

// Displays the dashboard in the Xcode preview
// Uses temporary storage without affecting saved expenses
#Preview {
    DashboardView()
        .modelContainer(for: Expense.self, inMemory: true)
}
