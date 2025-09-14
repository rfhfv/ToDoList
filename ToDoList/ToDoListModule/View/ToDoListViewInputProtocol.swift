//
//  ToDoListViewInputProtocol.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import Foundation

protocol ToDoListViewInputProtocol: AnyObject {
    func configViews()
    func showTasks(_ tasks: [Task], totalCount: Int)
    func showError(_ message: String)
}
