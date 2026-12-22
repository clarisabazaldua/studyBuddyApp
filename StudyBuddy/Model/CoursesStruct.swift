//
//  CoursesStruct.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 20/12/26.
//

import Foundation
import SwiftUI

class Course: Identifiable{
    let id = UUID()
    let name:String
    var location:String
    var courseTasks:Set<CourseTask>
    let courseSchedule:Set<DateInterval> // To be defined correctly
    let color:Color
    let symbol:String
    
    /*
    init(name: String, location: String, courseTasks: Set<CourseTask>, courseSchedule: Set<DateInterval>, color: Color, symbol: String) {
        self.name = name
        self.location = location
        self.courseTasks = courseTasks
        self.courseSchedule = courseSchedule
        self.color = color
        self.symbol = symbol
    }
     */
    init(name: String , location: String, courseTasks: Set<CourseTask> = Set<CourseTask>(), courseSchedule: Set<DateInterval>, color: Color, symbol: String) {
        self.name = name
        self.location = location
        self.courseTasks = courseTasks
        self.courseSchedule = courseSchedule
        self.color = color
        self.symbol = symbol
    }
}

extension Course: Equatable {
    static func == (lhs: Course, rhs: Course) -> Bool {
        return
            lhs.id == rhs.id
    }
}

struct CourseTask: Identifiable, Hashable{
    let id = UUID()
    let name:String
    var description:String
    let course:Course
    let dueDate:Date
    let reminder:DateComponents
    var status:String
    var courseName:String
    var courseSymbol:String
    var courseColor:Color
    
    init(name: String, description: String, course: Course, dueDate: Date, reminder: DateComponents, status: String) {
        self.name = name
        self.description = description
        self.course = course
        self.dueDate = dueDate
        self.reminder = reminder
        self.status = status
        courseName = course.name
        courseSymbol = course.symbol
        courseColor = course.color
    }
    
    
    // Hashable
    static func == (lhs: CourseTask, rhs: CourseTask) -> Bool {
        return lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

let sampleCourses: [Course] = [
    Course(name: "Calculus", location: "3-303", courseTasks: [],
           courseSchedule: [DateInterval(start: .now, duration: 5400)],
           color: Color.peach, symbol: "minus.forwardslash.plus"),
    Course(name: "Biology", location: "5-102", courseTasks: [],
           courseSchedule: [DateInterval(start: .now + 7200, duration: 5400)],
           color: Color.periwinkle, symbol: "testtube.2"),
    Course(name: "Physics", location: "4-210", courseTasks: [],
           courseSchedule: [DateInterval(start: .now + 14400, duration: 5400)],
           color: Color.rose, symbol: "atom"),
    Course(name: "Literature", location: "1-115", courseTasks: [],
           courseSchedule: [DateInterval(start: .now + 86400, duration: 5400)],
           color: Color.lilac, symbol: "book.closed"),
    Course(name: "Programming", location: "Lab 2", courseTasks: [],
           courseSchedule: [DateInterval(start: .now + 93600, duration: 7200)],
           color: Color.honey, symbol: "chevron.left.forwardslash.chevron.right"),
    Course(name: "History", location: "2-008", courseTasks: [],
           courseSchedule: [DateInterval(start: .now + 172800, duration: 5400)],
           color: Color.sky, symbol: "globe.americas")
]


let sampleTasks: [CourseTask] = [
    CourseTask(name: "Act 3.1", description: "Exercises 1–15, page 84",
               course: sampleCourses[0], dueDate: .now + 86400,
               reminder: DateComponents(hour: 18), status: "To do"),
    CourseTask(name: "Module 2 Project", description: "Cell structure poster",
               course: sampleCourses[1], dueDate: .now + 259200,
               reminder: DateComponents(hour: 20), status: "In progress"),
    CourseTask(name: "Lab Report", description: "Pendulum experiment",
               course: sampleCourses[2], dueDate: .now + 172800,
               reminder: DateComponents(hour: 19), status: "To do"),
    CourseTask(name: "Essay Draft", description: "Chapters 1–3 analysis",
               course: sampleCourses[3], dueDate: .now + 432000,
               reminder: DateComponents(hour: 17), status: "To do"),
    CourseTask(name: "Sorting Algorithms", description: "Bubble and merge sort",
               course: sampleCourses[4], dueDate: .now + 345600,
               reminder: DateComponents(hour: 21), status: "Done"),
    CourseTask(name: "Reading Quiz", description: "Unit 4, pages 120–145",
               course: sampleCourses[5], dueDate: .now + 604800,
               reminder: DateComponents(hour: 16), status: "In progress")
]

let sampleColorPalette: [Color] = [Color.peach, Color.rose, Color.honey, Color.mint, Color.sky, Color.periwinkle, Color.lilac]
