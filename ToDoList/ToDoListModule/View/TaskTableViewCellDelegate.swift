//
//  TaskTableViewCellDelegate.swift
//  ToDoList
//
//  Created by admin on 11.09.2025.
//

import Foundation

protocol TaskTableViewCellDelegate: AnyObject {
    func didToggleTaskCompletion(at cell: TaskTableViewCell)
}
