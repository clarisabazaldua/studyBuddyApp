//
//  HomePageView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 20/12/26.
//

import SwiftUI

struct HomePageBody: View {
    var body: some View {
        ZStack{
            Color.background.ignoresSafeArea()
            VStack{
                ZStack{
                    VStack{
                        Text("DOM · 20 DIC").font(.action).frame(maxWidth: .infinity, alignment: .leading)
                        Text("Welcome Back!").frame(maxWidth: .infinity, alignment: .leading).font(.custom("SpaceGrotesk-Bold", size: 39)).bold()
                    }.cardBorder(backgroundColor: Color.accent)
                }.padding(20)
                
                
                
                
                HStack{
                    Text("Upcoming Class").font(.sectionTitle).padding([.leading,.trailing],15)
                    Spacer()
                }
                CourseCardView(courseName: "Calculus", classroom: "3-303", courseColor: Color.red, courseSymbol: "minus.forwardslash.plus").padding(20)
                Divider().padding([.leading,.trailing],10)
                HStack{
                    Text("Upcoming Tasks").font(.sectionTitle).padding([.leading,.trailing],15)
                    Spacer()
                }
                TasksCardView(courseName: "Calculus", taskName: "Act 3.1", courseColor: Color.red, courseSymbol: "minus.forwardslash.plus")
                
                TasksCardView(courseName: "Biology", taskName: "Module 2 Project", courseColor: Color.blue, courseSymbol: "testtube.2")
                Spacer()
            }
        }
        
    }
    
}

struct HomePageView: View {
    var body: some View {
        HomePageBody()
            .toolbar{
                ToolbarItem(placement:.topBarLeading){
                    Image(systemName: "line.3.horizontal")
                }.sharedBackgroundVisibility(.hidden)
                ToolbarItem(placement:.topBarTrailing){
                    Text("StudyBuddy").font(.custom("SpaceGrotesk-Bold", size: 23))
                }.sharedBackgroundVisibility(.hidden)
            }.navigationBarTitleDisplayMode(.inline)
    }
}






struct TasksCardView: View{
    var courseName:String
    var dueDate = Date.now
    var taskName:String
    var courseColor:Color
    var courseSymbol:String = "minus.forwardslash.plus"
    var formater = DateFormatter()
    
    init(courseName: String, dueDate: Foundation::Date = Date.now, taskName: String, courseColor: Color, courseSymbol: String, formater: DateFormatter = DateFormatter()) {
        self.courseName = courseName
        self.dueDate = dueDate
        self.taskName = taskName
        self.courseColor = courseColor
        self.courseSymbol = courseSymbol
        self.formater = formater
    }
    
    var body: some View {
        GroupBox{
            HStack{
                VStack{
                    HStack{
                        Text(courseName).font(.caption).frame(alignment: .leading)
                        Image(systemName: courseSymbol)
                        Spacer()
                    }
                    HStack{
                        Text("\(taskName)").font(.title3)
                        Spacer()
                    }
                }
                Spacer()
                Text("Due: \(dueDate.formatted(date: .abbreviated, time: .shortened))").font(.caption)
                VStack{
                    Button("i"){
                    }.buttonStyle(.borderedProminent)
                }
            }.frame(maxWidth: .infinity)
        }.padding([.leading,.trailing],10).backgroundStyle(courseColor)
    }
}



#Preview {
    HomePageView()
}
