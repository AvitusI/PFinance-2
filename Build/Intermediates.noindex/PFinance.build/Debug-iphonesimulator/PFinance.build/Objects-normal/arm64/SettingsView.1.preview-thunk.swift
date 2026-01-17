import func SwiftUI.__designTimeFloat
import func SwiftUI.__designTimeString
import func SwiftUI.__designTimeInteger
import func SwiftUI.__designTimeBoolean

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
                Section(header: Text(__designTimeString("#34595_0", fallback: "Appearance"))) {
                    Toggle(isOn: $themeManager.isDarkMode) {
                        Text(__designTimeString("#34595_1", fallback: "Dark Mode"))
                    }
                }
            }
            .navigationTitle(__designTimeString("#34595_2", fallback: "Settings"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(__designTimeString("#34595_3", fallback: "Done")) {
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
