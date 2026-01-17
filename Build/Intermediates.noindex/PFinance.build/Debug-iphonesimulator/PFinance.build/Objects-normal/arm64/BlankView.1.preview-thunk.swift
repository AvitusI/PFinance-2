import func SwiftUI.__designTimeFloat
import func SwiftUI.__designTimeString
import func SwiftUI.__designTimeInteger
import func SwiftUI.__designTimeBoolean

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
        .frame(minWidth: __designTimeInteger("#35056_0", fallback: 0), maxWidth: .infinity, minHeight: __designTimeInteger("#35056_1", fallback: 0), maxHeight: .infinity)
        .background(bgColor)
        .edgesIgnoringSafeArea(.all)
    }
}

#Preview {
    BlankView(bgColor: .black)
}
