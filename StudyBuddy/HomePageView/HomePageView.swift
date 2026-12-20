//
//  HomePageView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 20/12/26.
//

import SwiftUI

struct HomePageView: View {
    var body: some View {
        NavigationView{
            VStack{
                HStack{
                    Image(systemName: "line.3.horizontal")
                    Spacer()
                }.padding(10)
                Text("Welcome Back!").font(.largeTitle).bold().padding(10)
                HStack{
                    Text("Upcoming Class").font(.title).padding([.leading,.trailing],30)
                    Spacer()
                }
                Spacer()
            }
        }
    }
}

struct CourseCardView: View{
    var body: some View {
        NavigationView{
            GroupBox{
                Text("Calculus")
            }
        }
    }
}

#Preview {
    CourseCardView()
}
