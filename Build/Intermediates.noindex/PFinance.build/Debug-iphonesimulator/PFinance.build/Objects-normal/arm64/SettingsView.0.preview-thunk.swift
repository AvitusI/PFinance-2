#sourceLocation(file: "/Volumes/MyDrive/xcode/PFinance-2/PFinance/View/SettingsView.swift", line: 1)
//
//  SettingsView.swift
//  PFinance
//
//  Created by PFinance App.
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Appearance")) {
                    Toggle(isOn: $themeManager.isDarkMode) {
                        Text("Dark Mode")
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(ThemeManager())
}
