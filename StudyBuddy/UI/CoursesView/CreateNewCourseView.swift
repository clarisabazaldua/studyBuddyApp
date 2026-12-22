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
    
    var body: some View {
        
            NavigationStack{
                ZStack{
                    Color.background.ignoresSafeArea()
                    VStack{
                    ScrollView{
                        VStack{
                            Text("Basic Data").font(.sectionTitle).frame(maxWidth: .infinity, alignment: .leading)
                            
                            Text("Course Name").font(.ticket).frame(maxWidth: .infinity, alignment: .leading)
                            TextField(text:$inputName){
                                Text("Ex. Calculus")
                            }.cardBorder(backgroundColor: Color.surface, interiorPadding: 15)
                            
                            Text("Classroom").font(.ticket).frame(maxWidth: .infinity, alignment: .leading)
                            TextField(text:$inputName){
                                Text("Ex. Building 3-302; Online")
                            }.cardBorder(backgroundColor: Color.surface, interiorPadding: 15)
                        }
                    }
                        
                    // Create Button
                    Button(action:{}){
                        Image(systemName: "checkmark")
                        Text("Create Course").font(.action)
                    }.foregroundColor(Color.surface).frame(maxWidth: .infinity).cardBorder(backgroundColor: Color.accent)
                    //
                }.padding([.leading,.trailing],20)
            }
            }.navigationTitle("New Course").toolbar{
                ToolbarItem(placement: .topBarLeading){
                    Text("New Course").font(.greeting).frame(maxWidth: .infinity, alignment: .leading)
                }.sharedBackgroundVisibility(.hidden)
            }.navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    CreateNewCourseView()
}
