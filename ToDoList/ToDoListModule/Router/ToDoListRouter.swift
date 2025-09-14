//
//  ToDoListRouter.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import UIKit

final class ToDoListRouter: ToDoListRouterInputProtocol {
    weak var entry: UIViewController?
    
    func presentTaskDetail(_ task: Task, _ delegate: EditTaskDelegate) {
        let editVC = EditTaskConfigurator().configure(task: task, delegate: delegate)
        entry?.navigationItem.backButtonTitle = Constants.back
        entry?.navigationController?.pushViewController(editVC, animated: true)
    }
    
    func presentShareSheet(items: [String]) {
        let activityViewController = UIActivityViewController(activityItems: items, applicationActivities: nil)
        
        activityViewController.popoverPresentationController?.sourceView = entry?.view
        entry?.present(activityViewController, animated: true, completion: nil)
    }
}
