//
//  ToDoListConfigurator.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import UIKit

final class  ToDoListConfigurator {
    func configure(coreDataManager: CoreDataManager) -> UIViewController {
        let view = ToDoListViewController()
        let presenter = ToDoListPresenter()
        let interactor = ToDoListInteractor(coreDataManager: coreDataManager)
        let router = ToDoListRouter()
        
        view.output = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.output = presenter
        router.entry = view
        
        return view
    }
}
