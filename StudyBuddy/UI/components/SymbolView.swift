//
//  SymbolsView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 21/12/26.
//

import SwiftUI

struct SymbolView: View {
    var symbolName:String 
    var backgroundColor:Color
    init(symbolName: String  = "minus.forwardslash.plus", backgroundColor: Color = Color.background) {
        self.symbolName = symbolName
        self.backgroundColor = backgroundColor
    }
    
    var body: some View {
        Image(systemName: symbolName).frame(width: 52, height: 52).cardBorder(backgroundColor: backgroundColor, interiorPadding: 0)
    }
}

#Preview {
    SymbolView(symbolName: "minus.forwardslash.plus")
}
