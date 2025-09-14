//
//  ToDoListOutputProtocol.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import UIKit

protocol ToDoListOutputProtocol: AnyObject {
    func viewDidLoad()
    func didFetchTasks(_ tasks: [Task])
    func didFailToFetchTasks(_ error: Error)
    func didSearchTextChange(_ text: String)
    func toggleTaskCompletion(at index: Int)
    func navigateToEditTask(_ task: Task)
    func deleteTask(_ task: Task)
    func navigateToCreateTask()
    func navigateToShareSheet(_ task: Task)
}
