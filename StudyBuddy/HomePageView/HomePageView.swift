//
//  HomePageView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 20/12/26.
//

import SwiftUI

struct HomePageView: View {
    var body: some View {
        TabView{
            Tab("Received", systemImage: "house") {
                VStack{
                    HStack{
                        Image(systemName: "line.3.horizontal")
                        Spacer()
                    }.padding(10)
                    Text("Welcome Back!").font(.largeTitle).bold().padding(10)
                    HStack{
                        Text("Upcoming Class").font(.title).padding([.leading,.trailing],15)
                        Spacer()
                    }
                    CourseCardView(courseName: "Calculus", classroom: "3-303", courseColor: Color.red, courseSymbol: "minus.forwardslash.plus" )
                    Divider().padding([.leading,.trailing],10)
                    HStack{
                        Text("Upcoming Tasks").font(.title).padding([.leading,.trailing],15)
                        Spacer()
                    }
                    TasksCardView(courseName: "Calculus", taskName: "Act 3.1", courseColor: Color.red, courseSymbol: "minus.forwardslash.plus")
                    
                    TasksCardView(courseName: "Biology", taskName: "Module 2 Project", courseColor: Color.blue, courseSymbol: "testtube.2")
                    Spacer()
                }
            }
            Tab("Schedule", systemImage: "calendar"){
                
            }
            Tab("Classes", systemImage: "backpack"){
                
            }
            Tab("Tasks", systemImage: "long.text.page.and.pencil"){
                
            }
        }
        
    }
}



struct CourseCardView: View{
    var courseName:String
    var courseTimeStart = Date.now
    var courseTimeEnd = Date.now + (2 * 3600)
    var classroom:String
    var courseColor:Color
    var courseSymbol:String = "minus.forwardslash.plus"
    var formater = DateFormatter()
    init(courseName: String, courseTimeStart: Foundation::Date = Date.now, courseTimeEnd:Foundation::Date = Date.now + (2 * 3600), classroom: String, courseColor: Color, courseSymbol: String, formater: DateFormatter = DateFormatter()) {
        self.courseName = courseName
        self.courseTimeStart = courseTimeStart
        self.courseTimeEnd = courseTimeEnd
        self.classroom = classroom
        self.courseColor = courseColor
        self.courseSymbol = courseSymbol
        self.formater = formater
    }
    
    var body: some View {
        GroupBox{
            HStack{
                VStack{
                    HStack{
                        Text(courseName).font(.title2).frame(alignment: .leading)
                        Image(systemName: "minus.forwardslash.plus")
                        Spacer()
                    }
                    HStack{
                        Text("\(courseTimeStart.formatted(date: .omitted, time:.shortened )) - \(courseTimeEnd.formatted(date: .omitted, time:.shortened ))").font(.caption)
                        Spacer()
                    }
                    HStack{
                        Text("Starts in: 1hr ").font(.caption)
                        Spacer()
                    }
                }
                Spacer()
                Text("Location: \(classroom)").font(.caption)
                VStack{
                    Button("i"){
                    }.buttonStyle(.borderedProminent)
                }
            }.frame(maxWidth: .infinity)
        }.padding([.leading,.trailing],10).backgroundStyle(courseColor)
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
