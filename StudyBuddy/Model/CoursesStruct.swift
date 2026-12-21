//
//  CoursesStruct.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 20/12/26.
//

import Foundation

struct Course: Identifiable{
    let id = UUID()
    let name:String
    var location:String
    var courseTasks:Set<Task>
    let courseSchedule:Set<Date> // To be defined correctly
    
}

struct Task: Identifiable, Hashable{
    let id = UUID()
}
