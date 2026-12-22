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
    var cornerRadius:CGFloat
    
    init(symbolName: String  = "minus.forwardslash.plus", backgroundColor: Color = Color.background, cornerRadius:CGFloat = 16) {
        self.symbolName = symbolName
        self.backgroundColor = backgroundColor
        self.cornerRadius = cornerRadius
    }
    
    var body: some View {
        Image(systemName: symbolName).frame(width: 52, height: 52).cardBorder(backgroundColor: backgroundColor,cornerRadius: cornerRadius, interiorPadding: 0 )
    }
}

#Preview {
    SymbolView(symbolName: "minus.forwardslash.plus")
}
