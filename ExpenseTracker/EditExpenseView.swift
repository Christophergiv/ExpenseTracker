//
//  EditExpenseView.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 11/27/26.
//

import SwiftUI
import SwiftData

struct EditExpenseView: View {

    // Provides access to the SwiftData model context
    @Environment(\.modelContext) private var modelContext

    // Allows the view to close and return to the previous screen
    @Environment(\.dismiss) private var dismiss

    // The existing expense selected by the user
    let expense: Expense

    // Stores editable values without immediately modifying the original expense
    @State private var name: String
    @State private var amount: String
    @State private var category: String
    @State private var date: Date

    // Controls the display and message of the error alert
    @State private var showAlert = false
    @State private var alertMessage = ""

    // Available expense categories
    private let categories = [
        "Food",
        "Housing",
        "Transportation",
        "Utilities",
        "Other"
    ]

    // Initializes the form with the existing expense information
    init(expense: Expense) {
        self.expense = expense

        // Sets the initial values of the state variables
        _name = State(initialValue: expense.name)
        _amount = State(initialValue: String(expense.amount))
        _category = State(initialValue: expense.category)
        _date = State(initialValue: expense.date)
    }

    var body: some View {
        Form {

            // Section containing the editable expense information
            Section("Expense Details") {

                // Allows the user to change the expense name
                TextField("Expense Name", text: $name)

                // Allows the user to change the amount using a decimal keyboard
                TextField("Amount", text: $amount)
                    .keyboardType(.decimalPad)

                // Allows the user to select a different category
                Picker("Category", selection: $category) {
                    ForEach(categories, id: \.self) { category in
                        Text(category)
                    }
                }

                // Allows the user to change the expense date
                DatePicker(
                    "Date",
                    selection: $date,
                    displayedComponents: .date
                )
            }

            // Saves the updated expense when the button is pressed
            Section {
                Button("Save Changes") {
                    saveChanges()
                }
            }
        }

        // Sets the navigation title
        .navigationTitle("Edit Expense")

        // Displays an alert if validation or saving fails
        .alert("Expense Error", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }

    // Validates and saves changes to the existing expense
    private func saveChanges() {

        // Checks that the expense name is not empty or only whitespace
        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            alertMessage = "Please enter an expense name."
            showAlert = true
            return
        }

        // Converts the amount from a String to a Double
        // Ensures the amount is finite and greater than zero
        guard let expenseAmount = Double(amount),
              expenseAmount.isFinite,
              expenseAmount > 0 else {
            alertMessage = "Please enter a valid amount greater than zero."
            showAlert = true
            return
        }

        // Updates the original expense with the validated information
        expense.name = name
        expense.amount = expenseAmount
        expense.category = category
        expense.date = date

        // Attempts to save the updated expense to SwiftData
        do {
            try modelContext.save()

            // Returns to the previous screen after successfully saving
            dismiss()

        } catch {

            // Reverts unsaved changes in the model context if saving fails
            modelContext.rollback()

            // Displays an error message to the user
            alertMessage = "Unable to save changes. Please try again."
            showAlert = true
        }
    }
}

// Displays the edit screen in the Xcode preview using a sample expense
#Preview {
    EditExpenseView(
        expense: Expense(
            name: "Rent",
            amount: 900.00,
            category: "Housing",
            date: Date()
        )
    )

    // Uses temporary storage for preview purposes
    .modelContainer(for: Expense.self, inMemory: true)
}
