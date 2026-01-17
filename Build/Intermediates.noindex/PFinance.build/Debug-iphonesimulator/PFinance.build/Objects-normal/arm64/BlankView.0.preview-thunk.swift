#sourceLocation(file: "/Volumes/MyDrive/xcode/PFinance-2/PFinance/View/BlankView.swift", line: 1)
//
//  BlankView.swift
//  PFinance
//
//  Created by Simon Ng on 4/9/2024.
//

import SwiftUI

struct BlankView : View {
    
    var bgColor: Color
    
    var body: some View {
        VStack {
            Spacer()
        }
        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
        .background(bgColor)
        .edgesIgnoringSafeArea(.all)
    }
}

#Preview {
    BlankView(bgColor: .black)
}
