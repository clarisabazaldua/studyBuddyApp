//
//  TaskCardView.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 21/12/26.
//

import SwiftUI

struct TasksCardView: View{
    // courses Atributes
    var task:CourseTask
    
    var body: some View {
        let courseName:String = task.courseName
        let courseColor:Color = task.courseColor
        let courseSymbol:String = task.courseSymbol
        let taskName = task.name
        let dueDate = task.dueDate
        
        HStack{
            SymbolView(symbolName: courseSymbol, backgroundColor: courseColor)
            VStack{
                Text(courseName).font(.ticket).frame(maxWidth: .infinity, alignment: .leading)
                Text(taskName).font(.cardTitle).frame(maxWidth: .infinity, alignment: .leading)
                Text(dueDate.formatted(date: .abbreviated, time: .shortened)).font(.detail).frame(maxWidth: .infinity, alignment: .leading)
            }
            VStack{
                Image(systemName: "chevron.right")
            }
        }.cardBorder(backgroundColor: Color.surface)
        
    }
}

#Preview {
    TasksCardView(task: sampleTasks[0])
}
