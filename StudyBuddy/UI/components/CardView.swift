//
//  CardView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 21/12/26.
//
import SwiftUI

struct CardView: ViewModifier {
    let bColor:Color
    let cornerRadius:CGFloat
    let borderColor:Color
    let lineWidth:CGFloat
    let interiorPadding:CGFloat
    
    init(bColor: Color, cornerRadius: CGFloat, borderColor: Color, lineWidth: CGFloat,interiorPadding:CGFloat) {
        self.bColor = bColor
        self.cornerRadius = cornerRadius
        self.borderColor = borderColor
        self.lineWidth = lineWidth
        self.interiorPadding = interiorPadding
    }
    
    func body(content: Content) -> some View {
        content
            .padding(interiorPadding)
            .background(RoundedRectangle(cornerRadius: cornerRadius).fill(bColor).stroke(.black,lineWidth: lineWidth)).foregroundColor(.black)
    }
}
extension View {
    func cardBorder(backgroundColor:Color, cornerRadius:CGFloat = 16, borderColor:Color = Color.black, lineWidth:CGFloat = 2, interiorPadding:CGFloat = 20) -> some View {
        modifier(CardView(bColor:backgroundColor,cornerRadius: cornerRadius, borderColor:borderColor, lineWidth:lineWidth, interiorPadding: interiorPadding))
    }
}

#Preview {
    Text("Hello").cardBorder(backgroundColor: Color.peach)
}
