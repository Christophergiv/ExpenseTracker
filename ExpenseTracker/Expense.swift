//
//  Expense.swift
//  ExpenseTracker
//
//  Created by Christopher Givens on 12/2/26.
//

import Foundation
import SwiftData

@Model
class Expense {
    
    var name: String
    var amount: Double
    var category: String
    var date: Date
    
    init(name: String, amount: Double, category: String, date: Date) {
        self.name = name
        self.amount = amount
        self.category = category
        self.date = date
    }
}
