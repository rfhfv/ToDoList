//
//  EditTaskDelegate.swift
//  ToDoList
//
//  Created by admin on 10.09.2025.
//

import Foundation

protocol EditTaskDelegate: AnyObject {
    func didEditTask(_ task: Task)
}
