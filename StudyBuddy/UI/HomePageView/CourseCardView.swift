//
//  CourseCardView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 21/12/26.
//

import SwiftUI

struct CourseCardView: View{
    let course:Course
    var infoButtonActivated:Bool

    init(course: Course, infoButtonActivated: Bool = false) {
        self.course = course
        self.infoButtonActivated = infoButtonActivated
    }
    
    var body: some View {
        let courseName = course.name
        let courseTimeStart = Date()
        let courseTimeEnd = Date()
        let classroom = course.location
        let courseColor = course.color
        let courseSymbol = course.symbol
        HStack{
            VStack{
                HStack{
                    SymbolView(symbolName: courseSymbol)
                    VStack{
                        Text(courseName).font(.sectionTitle).frame(maxWidth: .infinity,alignment: .leading)
                        
                        Text("\(courseTimeStart.formatted(date: .omitted, time:.shortened )) - \(courseTimeEnd.formatted(date: .omitted, time:.shortened ))").font(.detail).frame(maxWidth: .infinity, alignment: .leading)
                    }
                    Spacer()
                }
                Text("Classroom: \(classroom)").font(.ticket).frame(maxWidth: .infinity, alignment: .leading)
            }
            if infoButtonActivated{
                VStack{
                    Image(systemName: "chevron.right")
                }
            }
        }.cardBorder(backgroundColor: courseColor)
        
        
    }
}

#Preview {
    CourseCardView(course:sampleCourses[0])
}
