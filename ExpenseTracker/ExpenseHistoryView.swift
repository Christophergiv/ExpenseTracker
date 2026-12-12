//
//  ExpenseHistoryView.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 11/27/26.
//

import SwiftUI
import SwiftData

struct ExpenseHistoryView: View {

    // Provides access to the SwiftData model context
    @Environment(\.modelContext) private var modelContext

    // Retrieves saved expenses and sorts them from newest to oldest
    @Query(sort: \Expense.date, order: .reverse)
    private var expenses: [Expense]

    // Stores the currently selected month
    @State private var selectedMonth: Date = Date()

    // Filters expenses to only include the selected month
    private var filteredExpenses: [Expense] {
        expenses.filter { expense in
            Calendar.current.isDate(
                expense.date,
                equalTo: selectedMonth,
                toGranularity: .month
            )
        }
    }

    // Calculates the total spending for the selected month
    private var selectedMonthTotal: Double {
        filteredExpenses.reduce(0) { total, expense in
            total + expense.amount
        }
    }

    var body: some View {
        NavigationStack {

            // Displays the monthly summary and expense history
            List {

                // Month navigation
                HStack {

                    // Navigates to the previous month
                    Button {
                        changeMonth(by: -1)
                    } label: {
                        Image(systemName: "chevron.left")
                    }

                    Spacer()

                    // Displays the selected month and year
                    Text(selectedMonth, format: .dateTime.month(.wide).year())
                        .font(.headline)

                    Spacer()

                    // Navigates to the next month
                    Button {
                        changeMonth(by: 1)
                    } label: {
                        Image(systemName: "chevron.right")
                    }
                }

                // Allows each navigation button to work independently in the list
                .buttonStyle(.borderless)

                // Displays the spending summary for the selected month
                VStack(alignment: .leading, spacing: 8) {
                    Text("Total Expenses")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    // Displays the total expenses in US dollars
                    Text(selectedMonthTotal, format: .currency(code: "USD"))
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    // Displays the number of transactions
                    Text("\(filteredExpenses.count) transactions")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 10)

                // Loops through and displays expenses for the selected month
                ForEach(filteredExpenses) { expense in

                    // Opens the edit screen when an expense is selected
                    NavigationLink {
                        EditExpenseView(expense: expense)
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 5) {

                                // Displays the expense name
                                Text(expense.name)
                                    .font(.headline)

                                // Displays the expense category
                                Text(expense.category)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)

                                // Displays the formatted expense date
                                Text(expense.date, format: .dateTime.month().day().year())
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            // Separates the expense details from the amount
                            Spacer()

                            // Displays the expense amount in US dollars
                            Text(expense.amount, format: .currency(code: "USD"))
                                .fontWeight(.medium)
                        }
                    }
                }

                // Allows the user to swipe and delete an expense
                .onDelete(perform: deleteExpenses)
            }

            // Sets the title of the expense history screen
            .navigationTitle("Expense History")
        }
    }

    // Changes the selected month based on the provided value
    private func changeMonth(by value: Int) {

        // Adds or subtracts a month from the currently selected date
        if let newMonth = Calendar.current.date(
            byAdding: .month,
            value: value,
            to: selectedMonth
        ) {

            // Updates the selected month and refreshes the displayed expenses
            selectedMonth = newMonth
        }
    }

    // Deletes expenses selected by the user
    private func deleteExpenses(offsets: IndexSet) {

        // Identifies the expenses to delete using their list positions
        let expensesToDelete = offsets.map {
            filteredExpenses[$0]
        }

        // Animates the removal of expenses from the list
        withAnimation {
            for expense in expensesToDelete {

                // Removes the expense from the SwiftData model context
                modelContext.delete(expense)
            }
        }
    }
}

// Displays the expense history screen in the Xcode preview
#Preview {
    ExpenseHistoryView()

        // Uses temporary storage without affecting saved expenses
        .modelContainer(for: Expense.self, inMemory: true)
}
