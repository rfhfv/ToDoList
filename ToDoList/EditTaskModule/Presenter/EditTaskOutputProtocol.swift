//
//  EditTaskOutputProtocol.swift
//  ToDoList
//
//  Created by admin on 11.09.2025.
//

import Foundation

protocol EditTaskOutputProtocol {
    func viewDidLoad()
    func didFinishEditingTask(_ title: String, _ desc: String, _ dateString: String)
}
