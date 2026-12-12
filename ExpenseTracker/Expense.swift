//
//  Expense.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 11/27/26.
//

import Foundation
import SwiftData

// Allows SwiftData to manage and persist Expense objects
@Model
class Expense {

    // Stores the name of the expense
    var name: String

    // Stores the dollar amount of the expense
    var amount: Double

    // Stores the category of the expense
    var category: String

    // Stores the date of the expense
    var date: Date

    // Initializes a new Expense object with the provided information
    init(name: String, amount: Double, category: String, date: Date) {

        // Assigns the provided values to the object's properties
        self.name = name
        self.amount = amount
        self.category = category
        self.date = date
    }
}
