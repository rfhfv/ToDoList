//
//  ToDoListInteractorInputProtocol.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import UIKit

protocol ToDoListInteractorInputProtocol: AnyObject {
    func fetchTask()
    func loadTasksFromAPI()
    func ctreateTask(_ task: Task)
    func updateTask(_ task: Task)
    func deleteTask(_ task: Task)
}
