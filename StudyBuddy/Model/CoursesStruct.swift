//
//  CoursesStruct.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 20/12/26.
//

import Foundation

struct Course: Identifiable,Hashable{
    let id = UUID()
    let name:String
    var location:String
    var courseTasks:Set<CourseTask>
    let courseSchedule:Set<DateInterval> // To be defined correctly
    let color:String
    let symbol:String
    
}

struct CourseTask: Identifiable, Hashable{
    let id = UUID()
    let name:String
    var description:String
    let course:Course
    let dueDate:Date
    let reminder:DateComponents
    var status:String 
    
    
}
