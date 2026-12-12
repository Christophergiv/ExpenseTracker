//
//  AddExpenseView.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 11/27/26.
//

import SwiftUI
import SwiftData

struct AddExpenseView: View {

    // Access to the SwiftData database
    @Environment(\.modelContext) private var modelContext

    // Stores the information entered by the user
    @State private var name: String = ""
    @State private var amount: String = ""
    @State private var category: String = "Food"
    @State private var date: Date = Date()

    // Controls the display and message of the error alert
    @State private var showAlert = false
    @State private var alertMessage = ""

    // Expense categories for the user to select
    private let categories = [
        "Food",
        "Housing",
        "Transportation",
        "Utilities",
        "Other"
    ]

    var body: some View {
        NavigationStack {
            Form {

                // Section for containing the expense input fields
                Section("Expense Details") {

                    // Allows the user to enter the expense name
                    TextField("Expense Name", text: $name)

                    // Allows the user to enter a dollar amount
                    TextField("Amount", text: $amount)
                        .keyboardType(.decimalPad)

                    // Displays the available expense categories
                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { category in
                            Text(category)
                        }
                    }

                    // Allows the user to select the expense date
                    DatePicker(
                        "Date",
                        selection: $date,
                        displayedComponents: .date
                    )
                }

                // Calls saveExpense when the button is pressed
                Section {
                    Button("Save Expense") {
                        saveExpense()
                    }
                }
            }

            // Sets the title of the current screen
            .navigationTitle("Add Expense")

            // Displays an alert when the user enters invalid information
            .alert("Invalid Expense", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
        }
    }

    // Validates and saves a new expense
    private func saveExpense() {

        // Checks that the expense name is not empty or only whitespace
        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            alertMessage = "Please enter an expense name."
            showAlert = true
            return
        }

        // Converts the amount from a String to a Double
        // Checks that the amount is finite and greater than zero
        guard let expenseAmount = Double(amount),
              expenseAmount.isFinite,
              expenseAmount > 0 else {
            alertMessage = "Please enter a valid amount greater than zero."
            showAlert = true
            return
        }

        // Creates a new Expense object using the user's input
        let newExpense = Expense(
            name: name,
            amount: expenseAmount,
            category: category,
            date: date
        )

        // Inserts the new expense into the SwiftData model context
        modelContext.insert(newExpense)

        // Resets the form after adding the expense
        name = ""
        amount = ""
        category = "Food"
        date = Date()
    }
}

// Displays the view in the Xcode preview
// Uses a temporary database without affecting stored expenses
#Preview {
    AddExpenseView()
        .modelContainer(for: Expense.self, inMemory: true)
}
