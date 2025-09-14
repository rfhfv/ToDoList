//
//  ToDoListRouterInputProtocol.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import Foundation

protocol ToDoListRouterInputProtocol {
    func presentTaskDetail(_ task: Task, _ delegate: EditTaskDelegate)
    func presentShareSheet(items: [String])
}
