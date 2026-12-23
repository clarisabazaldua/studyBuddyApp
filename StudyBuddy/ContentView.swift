//
//  ContentView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 20/12/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    @State var selectedTab = 0
    
    init(){
        for fontFamily in UIFont.familyNames{
            print("\(fontFamily)")
            for font in UIFont.fontNames(forFamilyName: fontFamily){
                print("--\(font)")
            }
        }
    }
    
    var body: some View {
        NavigationStack{
            TabView(selection: $selectedTab){
                Tab("Home", systemImage: "house", value: 0){
                        HomePageView().toolbar{                             // TO BE CONFIGURED AS RESUSABLE
                            ToolbarItem(placement:.topBarLeading){
                                Image(systemName: "line.3.horizontal")
                            }.sharedBackgroundVisibility(.hidden)
                            
                            ToolbarItem(placement:.topBarTrailing){
                                Text("StudyBuddy").font(.custom("SpaceGrotesk-Bold", size: 23))
                            }.sharedBackgroundVisibility(.hidden)
                        }.navigationBarTitleDisplayMode(.inline)
                }
                
                Tab("Schedule", systemImage: "calendar", value: 1){
                    Text("Coming Soon")
                }
                
                Tab("Courses", systemImage: "book", value: 2){
                        CoursesMainPageView().toolbar{
                            ToolbarItem(placement:.topBarLeading){
                                Image(systemName: "line.3.horizontal")
                            }.sharedBackgroundVisibility(.hidden)
                            
                            ToolbarItem(placement:.topBarTrailing){
                                Text("StudyBuddy").font(.custom("SpaceGrotesk-Bold", size: 23))
                            }.sharedBackgroundVisibility(.hidden)
                    }
                }
                
                Tab("Tasks", systemImage: "pencil", value: 3){
                    Text("Coming Soon")
                }
                
                
                /*/ HomePage Tab
                 HomePageView().toolbar{
                 ToolbarItem(placement:.topBarLeading){
                 Image(systemName: "line.3.horizontal")
                 }.sharedBackgroundVisibility(.hidden)
                 ToolbarItem(placement:.topBarTrailing){
                 Text("StudyBuddy").font(.custom("SpaceGrotesk-Bold", size: 23))
                 }.sharedBackgroundVisibility(.hidden)
                 }.navigationBarTitleDisplayMode(.inline)
                 .tabItem{
                 Image(systemName: "house").renderingMode(.template)
                 Text("Home").font(.tabs)
                 }.tag(0)
                 
                 //Schedule Tab
                 Text("Coming soon").tabItem{
                 Image(systemName: "calendar").renderingMode(.template)
                 Text("Schedule").font(.tabs)
                 }
                 
                 // Courses Tab
                 CoursesMainPageView().tabItem{
                 Image(systemName: "book").renderingMode(.template)
                 Text("Schedule").font(.tabs)
                 }
                 */
                
            }.tabViewStyle(.tabBarOnly)
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
