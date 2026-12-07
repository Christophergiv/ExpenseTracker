# ExpenseTracker

## Developer
Christopher Givens

## Project Description

ExpenseTracker is an iOS application that helps users manage their personal expenses. Users can record daily expenses, organize them into categories, and view their spending history.

The goal of this application is to help users develop better spending habits by providing a simple and intuitive way to track, manage, and visualize their monthly expenses.

## Must-Have Features

All original must-have features have been implemented.

- Add an expense with a name, amount, category, and date.
- View a history of recorded expenses.
- Edit and delete existing expenses.
- Calculate and display total monthly spending.
- Display a chart showing spending by category.
- Save expense data locally using SwiftData.
- Navigate between the dashboard, add expense, and history screens.

## Additional Implemented Features

- Navigate between months in the expense history.
- Display total spending for the selected month.
- Display the number of monthly transactions.
- Display the highest spending category.
- Color-coded horizontal spending chart.
- Input validation for creating and editing expenses.
- Error alerts for invalid expense information.
- Swipe-to-delete functionality.

## Application Screens

### Dashboard

Displays the current month's total spending, number of expenses, spending by category, and highest spending category.

### Add Expense

Allows users to enter an expense name, amount, category, and date. Input validation prevents users from saving invalid expenses.

### Expense History

Displays recorded expenses for a selected month. Users can navigate between months, view monthly spending totals, edit expenses, and delete expenses.

### Edit Expense

Allows users to modify the information of an existing expense and save their changes.

## Application Screenshots

| Dashboard | Add Expense |
|:---:|:---:|
| <img src="screenshots/dashboard.png" width="250"> | <img src="screenshots/add-expense.png" width="250"> |

| Expense History | Edit Expense |
|:---:|:---:|
| <img src="screenshots/expense-history.png" width="250"> | <img src="screenshots/edit-expense.png" width="250"> |

## Technologies Used

- Swift
- SwiftUI
- SwiftData
- Swift Charts
- Xcode
- GitHub

## Project Structure

| File | Description |
|---|---|
| ExpenseTrackerApp.swift | Application entry point and SwiftData configuration |
| Expense.swift | Expense data model |
| ContentView.swift | Tab-based navigation |
| DashboardView.swift | Spending calculations and data visualization |
| AddExpenseView.swift | Expense creation and input validation |
| ExpenseHistoryView.swift | Expense history, monthly filtering, and deletion |
| EditExpenseView.swift | Expense editing and input validation |

## Estimated Development Time

| Feature | Estimated Hours |
|---|---:|
| Project setup and proposal | 1 |
| Wireframes and UI design | 2 |
| Expense data model | 1 |
| Dashboard | 2 |
| Add expense functionality | 2 |
| Expense history | 1 |
| Edit and delete expenses | 2 |
| SwiftData persistence | 1 |
| Spending chart | 2 |
| Testing and improvements | 2 |
| **Total** | **16** |

## Installation Instructions

1. Clone the ExpenseTracker GitHub repository.
2. Open ExpenseTracker.xcodeproj in Xcode.
3. Select an iPhone simulator or compatible physical device.
4. Build and run the application using Command + R.

## Wireframes

[View ExpenseTracker Wireframes](wireframes/wireframe.pdf)

## Future Improvements

- Set a monthly budget.
- Display the remaining monthly budget.
- Filter expenses by category.
- Provide alerts when approaching the monthly budget.

## AI Usage Disclosure

ChatGPT was used to assist with code generation, debugging, understanding Swift programming concepts, and improving the application's user interface. The application was developed incrementally, with the developer reviewing code, implementing features, and testing functionality throughout the development process.

## Project Type

Individual project.
