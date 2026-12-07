//
//  EditExpenseView.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 12/3/26.
//

import SwiftUI
import SwiftData

struct EditExpenseView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let expense: Expense

    @State private var name: String
    @State private var amount: String
    @State private var category: String
    @State private var date: Date
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    private let categories = [
        "Food",
        "Housing",
        "Transportation",
        "Utilities",
        "Other"
    ]

    init(expense: Expense) {
        self.expense = expense

        _name = State(initialValue: expense.name)
        _amount = State(initialValue: String(expense.amount))
        _category = State(initialValue: expense.category)
        _date = State(initialValue: expense.date)
    }

    var body: some View {
        Form {

            Section("Expense Details") {

                TextField("Expense Name", text: $name)

                TextField("Amount", text: $amount)
                    .keyboardType(.decimalPad)

                Picker("Category", selection: $category) {
                    ForEach(categories, id: \.self) { category in
                        Text(category)
                    }
                }

                DatePicker(
                    "Date",
                    selection: $date,
                    displayedComponents: .date
                )
            }

            Section {
                Button("Save Changes") {
                    saveChanges()
                }
            }
        }
        .navigationTitle("Edit Expense")
        .alert("Expense Error", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }
    private func saveChanges() {

        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            alertMessage = "Please enter an expense name."
            showAlert = true
            return
        }

        guard let expenseAmount = Double(amount),
              expenseAmount.isFinite,
              expenseAmount > 0 else {
            alertMessage = "Please enter a valid amount greater than zero."
            showAlert = true
            return
        }

        expense.name = name
        expense.amount = expenseAmount
        expense.category = category
        expense.date = date

        do {
            try modelContext.save()
            dismiss()
        } catch {
            modelContext.rollback()
            alertMessage = "Unable to save changes. Please try again."
            showAlert = true
        }
    }
}

#Preview {
    EditExpenseView(
        expense: Expense(
            name: "Rent",
            amount: 900.00,
            category: "Housing",
            date: Date()
        )
    )
    .modelContainer(for: Expense.self, inMemory: true)
}
