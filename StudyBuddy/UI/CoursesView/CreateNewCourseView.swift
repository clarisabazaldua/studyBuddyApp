//
//  CreateNewCourseView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 21/12/26.
//

import SwiftUI

struct CreateNewCourseView: View {
    @State var inputName = ""
    @State var location = ""
    @State var selectedSchedule = false
    
    var body: some View {
        
        NavigationStack{
            ZStack{
                Color.background.ignoresSafeArea()
                VStack{ // VStack Full Screen
                    ScrollView{ // VStack Scroll View
                        VStack{
                            // Basic Data Section
                            Text("Basic Data").font(.sectionTitle).frame(maxWidth: .infinity, alignment: .leading)
                            
                            Text("Course Name").font(.ticket).frame(maxWidth: .infinity, alignment: .leading)
                            TextField(text:$inputName){
                                Text("Ex. Calculus")
                            }.cardBorder(backgroundColor: Color.surface, interiorPadding: 15)
                            
                            Text("Classroom").font(.ticket).frame(maxWidth: .infinity, alignment: .leading)
                            TextField(text:$inputName){
                                Text("Ex. Building 3-302; Online")
                            }.cardBorder(backgroundColor: Color.surface, interiorPadding: 15)
                            
                            // Schedule Configuration
                            Text("Schedule").font(.sectionTitle).frame(maxWidth: .infinity, alignment: .leading)
                            NavigationLink(destination: Color.gray){
                                HStack{
                                    if (selectedSchedule == false){
                                        Image(systemName: "plus")
                                        Text("Add Course Dates").font(.ticket).frame(maxWidth: .infinity, alignment: .leading)
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                    }
                                }.cardBorder(backgroundColor: .surface)
                            }
                            
                            // Colors and Symbols Section
                            Text("Color and Symbol").font(.sectionTitle).frame(maxWidth: .infinity, alignment: .leading)
                            NavigationLink(destination: Color.gray){
                                HStack{
                                    SymbolView(symbolName: "",backgroundColor: Color.peach,  cornerRadius: 12)
                                    VStack{
                                        Text("Add Course Dates").font(.action).frame(maxWidth: .infinity, alignment: .leading)
                                        Text("Add Course Dates").font(.detail).frame(maxWidth: .infinity, alignment: .leading)
                                    }
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                }.cardBorder(backgroundColor: .surface,interiorPadding: 10)
                            }
                            
                            NavigationLink(destination: Color.gray){
                                HStack{
                                    SymbolView(symbolName: "star", cornerRadius: 12)
                                    VStack{
                                        Text("Add Course Dates").font(.action).frame(maxWidth: .infinity, alignment: .leading)
                                        Text("Add Course Dates").font(.detail).frame(maxWidth: .infinity, alignment: .leading)
                                    }
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                }.cardBorder(backgroundColor: .surface,interiorPadding: 10)
                            }
                            
                            
                        }.padding([.leading,.trailing],20)
                    }
                    
                    // Create Button
                    Button(action:{}){
                        Image(systemName: "checkmark")
                        Text("Create Course").font(.action)
                    }.foregroundColor(Color.surface).frame(maxWidth: .infinity).cardBorder(backgroundColor: Color.accent).padding([.leading,.trailing],20)
                    //
                }
            }
        }.toolbar{
            ToolbarItem(placement: .topBarLeading){
                Text("New Course").font(.greeting).frame(maxWidth: .infinity, alignment: .leading)
            }.sharedBackgroundVisibility(.hidden)
        }.navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    CreateNewCourseView()
}
