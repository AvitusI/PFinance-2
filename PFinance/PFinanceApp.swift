//
//  PFinanceApp.swift
//  PFinance
//
//  Created by Simon Ng on 4/9/2024.
//

import SwiftUI
import SwiftData

@main
struct PFinanceApp: App {
    var body: some Scene {
        WindowGroup {
            DashboardView()
        }
        .modelContainer(for: PaymentActivity.self)
    }
}
