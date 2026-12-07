//
//  AddExpenseView.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 12/3/26.
//

import SwiftUI
import SwiftData

struct AddExpenseView: View {
    
    @Environment(\.modelContext) private var modelContext
    
    @State private var name: String = ""
    @State private var amount: String = ""
    @State private var category: String = "Food"
    @State private var date: Date = Date()
    @State private var showAlert = false
    @State private var alertMessage = ""
    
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
                    Button("Save Expense") {
                        saveExpense()
                    }
                }
            }
            .navigationTitle("Add Expense")
            
            .alert("Invalid Expense", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
        }
    }
    
    private func saveExpense() {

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

        let newExpense = Expense(
            name: name,
            amount: expenseAmount,
            category: category,
            date: date
        )

        modelContext.insert(newExpense)

        name = ""
        amount = ""
        category = "Food"
        date = Date()
    }
    
}

#Preview {
    AddExpenseView()
        .modelContainer(for: Expense.self, inMemory: true)
}
