//
//  HomePageView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 20/12/26.
//

import SwiftUI

struct HomePageBody: View {
    var upcomingCourse = sampleCourses[0]
    var body: some View {
        ZStack{
            Color.background.ignoresSafeArea()
            ScrollView{
                // Welcome Back Banner
                VStack{
                    Text("DOM · 20 DIC").font(.action).frame(maxWidth: .infinity, alignment: .leading)
                    Text("Welcome Back!").frame(maxWidth: .infinity, alignment: .leading).font(.custom("SpaceGrotesk-Bold", size: 39)).bold()
                }.cardBorder(backgroundColor: Color.accent).padding([.leading,.trailing],20)
                
                // Upcoming Class Section
                Text("Upcoming Class").font(.sectionTitle).frame(maxWidth: .infinity, alignment: .leading).padding([.leading,.trailing],20)
                CourseCardView(courseName: upcomingCourse.name, classroom: upcomingCourse.location, courseColor: upcomingCourse.color, courseSymbol: "minus.forwardslash.plus").padding([.leading, .trailing],20)
                
                // Upcoming Tasks Section
                Text("Upcoming Tasks").font(.sectionTitle).frame(maxWidth: .infinity, alignment: .leading).padding([.leading,.trailing],20)
                
                ForEach(sampleTasks, id: \.id) { task in
                    TasksCardView(task: task).padding([.leading, .trailing],20)
                }
                Spacer()
            }
        }
        
    }
    
}

struct HomePageView: View {
    var body: some View {
        HomePageBody()
            
    }
}



#Preview {
    HomePageView()
}
