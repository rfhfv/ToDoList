//
//  Task.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import Foundation

struct ToDoResponse: Decodable {
    let todos: [Task]?
    let total: Int
    let skip: Int
    let limit: Int
}

struct Task: Decodable {
    let id: Int
    var todo: String
    var desc: String?
    var completed: Bool
    let userId: Int
    var date: Date? = Date()
}
