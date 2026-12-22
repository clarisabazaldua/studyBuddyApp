//
//  CoursesMainPageView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 21/12/26.
//

import SwiftUI

struct CoursesMainPageView: View {
    var body: some View {
        ZStack{
            Color.background.ignoresSafeArea()
            NavigationStack{
                ScrollView{
                    Text("My Courses").font(.greeting).frame(maxWidth: .infinity, alignment: .leading).padding([.leading],20)
                    NavigationLink(destination: CreateNewCourseView()){
                        HStack{
                            SymbolView(symbolName: "plus")
                            Text("New Course").font(.cardTitle).frame(maxWidth: .infinity,alignment: .leading).padding([.leading],10)
                        }
                    }.cardBorder(backgroundColor: Color.actionPrimary).frame(maxWidth: .infinity, alignment: .leading).padding([.leading, .trailing],20)
                    
                    Text("Enrolled").font(.sectionTitle).frame(maxWidth: .infinity, alignment: .leading).padding([.leading],20)
                    
                    ForEach(sampleCourses, id: \.id) { course in
                        CourseCardView(course: course,infoButtonActivated: true).padding([.trailing,.leading],20).padding([.bottom], 5)
                    }
                    Spacer()
                }
                
            }
        }
        
    }
}

#Preview {
    CoursesMainPageView()
}
