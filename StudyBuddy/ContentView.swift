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
    
    init(){
        for fontFamily in UIFont.familyNames{
            print("\(fontFamily)")
            for font in UIFont.fontNames(forFamilyName: fontFamily){
                print("--\(font)")
            }
        }
    }

    var body: some View {
        
        /*
        NavigationSplitView {
            List {
                ForEach(items) { item in
                    NavigationLink {
                        Text("Item at \(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
                    } label: {
                        Text(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "plus")
                    }
                }
            }
        } detail: {
            Text("Select an item")
        }
         */
        @State var selectedTab = 0
        
        TabView(selection: $selectedTab){
            NavigationView{
                HomePageView().toolbar{
                    ToolbarItem(placement:.topBarLeading){
                        Image(systemName: "line.3.horizontal")
                    }.sharedBackgroundVisibility(.hidden)
                    ToolbarItem(placement:.topBarTrailing){
                        Text("StudyBuddy").font(.custom("SpaceGrotesk-Bold", size: 23))
                    }.sharedBackgroundVisibility(.hidden)
                }.navigationBarTitleDisplayMode(.inline)
            }.tabItem{
                Image(systemName: "house").renderingMode(.template)
                Text("Home").font(.tabs)
            }.tag(0)
            
            Text("Coming soon").tabItem{
                Image(systemName: "calendar").renderingMode(.template)
                Text("Schedule").font(.tabs)
            }
        }.backgroundStyle(.surface)
    }

    private func addItem() {
        withAnimation {
            let newItem = Item(timestamp: Date())
            modelContext.insert(newItem)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
