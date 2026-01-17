import func SwiftUI.__designTimeFloat
import func SwiftUI.__designTimeString
import func SwiftUI.__designTimeInteger
import func SwiftUI.__designTimeBoolean

#sourceLocation(file: "/Volumes/MyDrive/xcode/PFinance-2/PFinance/View/DashboardView.swift", line: 1)
//
//  DashboardView.swift
//  PFinance
//
//  Created by Simon Ng on 4/9/2024.
//

import SwiftUI
import SwiftData

enum TransactionDisplayType {
    case all
    case income
    case expense
}

struct DashboardView: View {
    
    @Environment(\.modelContext) var modelContext
    
    @Query var paymentActivities: [PaymentActivity]
    
    @State private var showPaymentDetails = false
    @State private var editPaymentDetails = false
    
    private var totalIncome: Double {
        let total = paymentActivities
            .filter {
                $0.type == .income
            }.reduce(__designTimeInteger("#5744_0", fallback: 0)) {
                $0 + $1.amount
            }
        
        return total
    }
    
    private var totalExpense: Double {
        let total = paymentActivities
            .filter {
                $0.type == .expense
            }.reduce(__designTimeInteger("#5744_1", fallback: 0)) {
                $0 + $1.amount
            }
        
        return total
    }
    
    private var totalBalance: Double {
        return totalIncome - totalExpense
    }
    
    private var paymentDataForView: [PaymentActivity] {
        
        switch listType {
        case .all:
            return paymentActivities
                .sorted(by: { $0.date.compare($1.date) == .orderedDescending })
        case .income:
            return paymentActivities
                .filter { $0.type == .income }
                .sorted(by: { $0.date.compare($1.date) == .orderedDescending })
        case .expense:
            return paymentActivities
                .filter { $0.type == .expense }
                .sorted(by: { $0.date.compare($1.date) == .orderedDescending })
        }
    }
    
    @State private var listType: TransactionDisplayType = .all
    @State private var selectedPaymentActivity: PaymentActivity?
    
    var body: some View {
        ZStack {
            ScrollView(showsIndicators: __designTimeBoolean("#5744_2", fallback: false)) {
                MenuBar() {
                    PaymentFormView()
                }
                .listRowInsets(EdgeInsets())
                
                VStack {
                    TotalBalanceCard(totalBalance: totalBalance)
                        .padding(.vertical)
                    
                    HStack(spacing: __designTimeInteger("#5744_3", fallback: 15)) {
                        IncomeCard(income: totalIncome)
                        ExpenseCard(expense: totalExpense)
                    }
                    .padding(.bottom)
                    
                    TransactionHeader(listType: $listType)
                        .padding(.bottom)
                }
                
                // List the transaction records
                ForEach(paymentDataForView) { transaction in
                    TransactionCellView(transaction: transaction)
                        .onTapGesture {
                            self.showPaymentDetails = __designTimeBoolean("#5744_4", fallback: true)
                            self.selectedPaymentActivity = transaction
                        }
                        .contextMenu {
                            Button(action: {
                                // Edit payment details
                                self.editPaymentDetails = __designTimeBoolean("#5744_5", fallback: true)
                                self.selectedPaymentActivity = transaction
                                
                            }) {
                                HStack {
                                    Text(__designTimeString("#5744_6", fallback: "Edit"))
                                    Image(systemName: __designTimeString("#5744_7", fallback: "pencil"))
                                }
                            }
                            
                            Button(action: {
                                // Delete the selected payment
                                self.delete(payment: transaction)
                            }) {
                                HStack {
                                    Text(__designTimeString("#5744_8", fallback: "Delete"))
                                    Image(systemName: __designTimeString("#5744_9", fallback: "trash"))
                                }
                            }
                        }
                }
                .sheet(isPresented: self.$editPaymentDetails) {
                    PaymentFormView(payment: self.selectedPaymentActivity)
                }
                .sheet(isPresented: $showPaymentDetails) {
                    PaymentDetailView(payment: selectedPaymentActivity!)
                        .presentationDetents([.medium, .large])
                }
            }
            .padding(.horizontal)
            
            if showPaymentDetails {
                
                BlankView(bgColor: .black)
                    .opacity(__designTimeFloat("#5744_10", fallback: 0.3))
            }
        }
        
        
    }
    
    private func delete(payment: PaymentActivity) {
        
        self.modelContext.delete(payment)
    }
    
}

struct MenuBar<Content>: View where Content: View {
    @State private var showPaymentForm = false
    
    let modalContent: () -> Content
    
    var body: some View {
        ZStack(alignment: .trailing) {
            HStack(alignment: .center) {
                Spacer()
                
                VStack(alignment: .center) {
                    Text(Date.today.string(with: __designTimeString("#5744_11", fallback: "EEEE, MMM d, yyyy")))
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text(__designTimeString("#5744_12", fallback: "Personal Finance"))
                        .font(.title)
                        .fontWeight(.black)
                }
                
                Spacer()
            }
            
            Button(action: {
                self.showPaymentForm = __designTimeBoolean("#5744_13", fallback: true)
            }) {
                Image(systemName: __designTimeString("#5744_14", fallback: "plus.circle"))
                    .font(.title)
                    .foregroundColor(.primary)
            }
            
            .sheet(isPresented: self.$showPaymentForm, onDismiss: {
                self.showPaymentForm = __designTimeBoolean("#5744_15", fallback: false)
            }) {
                self.modalContent()
            }
        }
        
    }
}

struct TotalBalanceCard: View {
    var totalBalance = 0.0
    
    var body: some View {
        
        ZStack {
            Rectangle()
                .foregroundColor(Color(__designTimeString("#5744_16", fallback: "TotalBalanceCard")))
                .cornerRadius(__designTimeFloat("#5744_17", fallback: 15.0))
            
            VStack {
                Text(__designTimeString("#5744_18", fallback: "Total Balance"))
                .font(.system(.largeTitle, design: .rounded))
                .fontWeight(.black)
                .foregroundColor(.white)
                Text(NumberFormatter.currency(from: totalBalance))
                    .font(.system(size: __designTimeInteger("#5744_19", fallback: 80), design: .rounded))
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .minimumScaleFactor(__designTimeFloat("#5744_20", fallback: 0.1))
            }
        }
        .frame(height: __designTimeInteger("#5744_21", fallback: 200))
        
    }
}

struct IncomeCard: View {
    var income = 0.0
    
    var body: some View {
        
        ZStack {
            Rectangle()
                .foregroundColor(Color(__designTimeString("#5744_22", fallback: "IncomeCard")))
                .cornerRadius(__designTimeFloat("#5744_23", fallback: 15.0))
            
            VStack {
                Text(__designTimeString("#5744_24", fallback: "Income"))
                    .font(.system(.title, design: .rounded))
                    .fontWeight(.black)
                    .foregroundColor(.white)
                Text(NumberFormatter.currency(from: income))
                    .font(.system(.title, design: .rounded))
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .minimumScaleFactor(__designTimeFloat("#5744_25", fallback: 0.1))
            }
        }
        .frame(height: __designTimeInteger("#5744_26", fallback: 150))
        
    }
}

struct ExpenseCard: View {
    var expense = 0.0
    
    var body: some View {
        
        ZStack {
            Rectangle()
                .foregroundColor(Color(__designTimeString("#5744_27", fallback: "ExpenseCard")))
                .cornerRadius(__designTimeFloat("#5744_28", fallback: 15.0))
            
            VStack {
                Text(__designTimeString("#5744_29", fallback: "Expense"))
                    .font(.system(.title, design: .rounded))
                    .fontWeight(.black)
                    .foregroundColor(.white)
                    .fixedSize()
                Text(NumberFormatter.currency(from: expense))
                    .font(.system(.title, design: .rounded))
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .minimumScaleFactor(__designTimeFloat("#5744_30", fallback: 0.1))
                
            }
        }
        .frame(height: __designTimeInteger("#5744_31", fallback: 150))
        
    }
}

struct TransactionHeader: View {
    @Binding var listType: TransactionDisplayType
    
    var body: some View {
        VStack {
            HStack {
                Text(__designTimeString("#5744_32", fallback: "Recent transactions"))
                    .font(.headline)
                    .foregroundColor(Color(__designTimeString("#5744_33", fallback: "Heading")))
                Spacer()
            }
            .padding(.bottom, __designTimeInteger("#5744_34", fallback: 5))
            
            HStack {
                Group {
                    Text(__designTimeString("#5744_35", fallback: "All"))
                        .padding(__designTimeInteger("#5744_36", fallback: 3))
                        .padding(.horizontal, __designTimeInteger("#5744_37", fallback: 10))
                        .background(listType == .all ? Color(__designTimeString("#5744_38", fallback: "PrimaryButton")) : Color(__designTimeString("#5744_39", fallback: "SecondaryButton")))
                        .onTapGesture {
                            self.listType = .all
                        }
                    
                    Text(__designTimeString("#5744_40", fallback: "Income"))
                        .padding(__designTimeInteger("#5744_41", fallback: 3))
                        .padding(.horizontal, __designTimeInteger("#5744_42", fallback: 10))
                        .background(listType == .income ? Color(__designTimeString("#5744_43", fallback: "PrimaryButton")) : Color(__designTimeString("#5744_44", fallback: "SecondaryButton")))
                        .onTapGesture {
                            self.listType = .income
                        }
                    
                    Text(__designTimeString("#5744_45", fallback: "Expense"))
                        .padding(__designTimeInteger("#5744_46", fallback: 3))
                        .padding(.horizontal, __designTimeInteger("#5744_47", fallback: 10))
                        .background(listType == .expense ? Color(__designTimeString("#5744_48", fallback: "PrimaryButton")) : Color(__designTimeString("#5744_49", fallback: "SecondaryButton")))
                        .onTapGesture {
                            self.listType = .expense
                        }
                }
                .font(.system(.subheadline, design: .rounded))
                .foregroundColor(.white)
                .cornerRadius(__designTimeInteger("#5744_50", fallback: 15))
                
                Spacer()
            }
        }
    }
}



struct TransactionCellView: View {
    
    var transaction: PaymentActivity
    
    var body: some View {
        
        HStack(spacing: __designTimeInteger("#5744_51", fallback: 20)) {
            
            Image(systemName: transaction.type == .income ? __designTimeString("#5744_52", fallback: "arrowtriangle.up.circle.fill") : __designTimeString("#5744_53", fallback: "arrowtriangle.down.circle.fill"))
                .font(.title)
                .foregroundColor(Color(transaction.type == .income ? __designTimeString("#5744_54", fallback: "IncomeCard") : __designTimeString("#5744_55", fallback: "ExpenseCard")))
            
            VStack(alignment: .leading) {
                Text(transaction.name)
                    .font(.system(.body, design: .rounded))
                Text(transaction.date.string())
                    .font(.system(.caption, design: .rounded))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Text((transaction.type == .income ? __designTimeString("#5744_56", fallback: "+") : __designTimeString("#5744_57", fallback: "-")) + NumberFormatter.currency(from: transaction.amount))
                .font(.system(.headline, design: .rounded))
            
        }
        .padding(.vertical, __designTimeInteger("#5744_58", fallback: 5))
        
    }
}

#Preview("Dashboard") {
    DashboardView()
        .modelContainer(previewContainer)
}

#Preview("MenuBar") {
    MenuBar() {
        PaymentFormView()
    }
}

#Preview("TotalBalanceCard") {
    TotalBalanceCard(totalBalance: __designTimeInteger("#5744_59", fallback: 2000))
}

#Preview("IncomeCard") {
    IncomeCard(income: __designTimeInteger("#5744_60", fallback: 1000))
}

#Preview("ExpenseCard") {
    ExpenseCard(expense: __designTimeInteger("#5744_61", fallback: 500))
}

#Preview("TransactionHeader") {
    TransactionHeader(listType: .constant(.all))
}

#Preview("TransactionCellView") {
    TransactionCellView(transaction: .init(date: .today, name: __designTimeString("#5744_62", fallback: "Flight Ticket"), amount: __designTimeInteger("#5744_63", fallback: 200), type: .expense))
}



@MainActor
let previewContainer: ModelContainer = {
    do {
        let container = try ModelContainer(for: PaymentActivity.self, configurations: .init(isStoredInMemoryOnly: true))

        for index in 0..<10 {
            let random = Bool.random()
            let newItem = PaymentActivity(
                date: random ? .today : .tomorrow,
                name: random ? "Freelance" : "Flight Ticket",
                amount: random ? 300 : 200,
                type: random ? .income : .expense)
            container.mainContext.insert(newItem)
        }

        return container
    } catch {
        fatalError("Failed to create container")
    }
}()
