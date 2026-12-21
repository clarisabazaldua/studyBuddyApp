//
//  CourseCardView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 21/12/26.
//

import SwiftUI

struct CourseCardView: View{
    var courseName:String
    var courseTimeStart = Date.now
    var courseTimeEnd = Date.now + (2 * 3600)
    var classroom:String
    var courseColor:Color
    var courseSymbol:String = "minus.forwardslash.plus"
    var formater = DateFormatter()
    
    
    
    init(courseName: String = "Calculus", courseTimeStart: Foundation::Date = Date.now, courseTimeEnd:Foundation::Date = Date.now + (2 * 3600), classroom: String = "3-302", courseColor: Color = .calculusRed, courseSymbol: String = "minus.forwardslash.plus", formater: DateFormatter = DateFormatter()) {
        self.courseName = courseName
        self.courseTimeStart = courseTimeStart
        self.courseTimeEnd = courseTimeEnd
        self.classroom = classroom
        self.courseColor = courseColor
        self.courseSymbol = courseSymbol
        self.formater = formater
    }
    
    var body: some View {
        VStack{
            HStack{
                SymbolView(symbolName: courseSymbol)
                VStack{
                    Text(courseName).font(.sectionTitle).frame(maxWidth: .infinity,alignment: .leading)
                    
                    Text("\(courseTimeStart.formatted(date: .omitted, time:.shortened )) - \(courseTimeEnd.formatted(date: .omitted, time:.shortened ))").font(.detail).frame(maxWidth: .infinity, alignment: .leading)
                }
                
                Spacer()
                VStack{
                    ZStack{
                        Color.background
                        Image(systemName: "arrow.up.right")
                    }.frame(width: 44, height: 44).cornerRadius(14)
                }
            }
            Text(classroom).font(.ticket).frame(maxWidth: .infinity, alignment: .leading)
        }.cardBorder(backgroundColor: Color.calculusRed)
    }
}

#Preview {
    CourseCardView()
}
