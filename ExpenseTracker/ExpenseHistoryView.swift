//
//  ExpenseHistoryView.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 12/3/26.
//

import SwiftUI
import SwiftData

struct ExpenseHistoryView: View {
    
    @Environment(\.modelContext) private var modelContext

    @Query(sort: \Expense.date, order: .reverse)
    private var expenses: [Expense]

    @State private var selectedMonth: Date = Date()

    private var filteredExpenses: [Expense] {
        expenses.filter { expense in
            Calendar.current.isDate(
                expense.date,
                equalTo: selectedMonth,
                toGranularity: .month
            )
        }
    }
    
    private var selectedMonthTotal: Double {
        filteredExpenses.reduce(0) { total, expense in
            total + expense.amount
        }
    }
    
    var body: some View {
        NavigationStack {
            List {

                // Month navigation
                HStack {
                    Button {
                        changeMonth(by: -1)
                    } label: {
                        Image(systemName: "chevron.left")
                    }

                    Spacer()

                    Text(selectedMonth, format: .dateTime.month(.wide).year())
                        .font(.headline)

                    Spacer()

                    Button {
                        changeMonth(by: 1)
                    } label: {
                        Image(systemName: "chevron.right")
                    }
                }
                .buttonStyle(.borderless)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Total Expenses")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(selectedMonthTotal, format: .currency(code: "USD"))
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("\(filteredExpenses.count) transactions")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 10)

                // Display filtered expenses
                ForEach(filteredExpenses) { expense in
                    NavigationLink {
                        EditExpenseView(expense: expense)
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 5) {
                                Text(expense.name)
                                    .font(.headline)

                                Text(expense.category)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)

                                Text(expense.date, format: .dateTime.month().day().year())
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            Text(expense.amount, format: .currency(code: "USD"))
                                .fontWeight(.medium)
                        }
                    }
                }
                .onDelete(perform: deleteExpenses)
            }
            .navigationTitle("Expense History")
        }
    }
    
    private func changeMonth(by value: Int) {
        if let newMonth = Calendar.current.date(
            byAdding: .month,
            value: value,
            to: selectedMonth
        ) {
            selectedMonth = newMonth
        }
    }
    
    private func deleteExpenses(offsets: IndexSet) {
        let expensesToDelete = offsets.map {
            filteredExpenses[$0]
        }

        withAnimation {
            for expense in expensesToDelete {
                modelContext.delete(expense)
            }
        }
    }
}

#Preview {
    ExpenseHistoryView()
        .modelContainer(for: Expense.self, inMemory: true)
}
