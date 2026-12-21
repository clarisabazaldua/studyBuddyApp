//
//  SymbolsView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 21/12/26.
//

import SwiftUI

struct SymbolView: View {
    var symbolName:String = "minus.forwardslash.plus"
    init(symbolName: String) {
        self.symbolName = symbolName
    }
    
    var body: some View {
        ZStack{
            Color.background
            Image(systemName: symbolName)
        }.frame(width: 52, height: 52).cornerRadius(15)
    }
}

#Preview {
    SymbolView(symbolName: "minus.forwardslash.plus")
}
