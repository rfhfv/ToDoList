//
//  EditTaskConfigurator.swift
//  ToDoList
//
//  Created by admin on 11.09.2025.
//

import UIKit

final class EditTaskConfigurator {
    func configure(task: Task, delegate: EditTaskDelegate) -> UIViewController {
        let view = EditTaskViewController()
        let presenter = EditTaskPresenter(task: task)
        
        view.output = presenter
        presenter.view = view
        presenter.delegate = delegate
        
        return view
    }
}
