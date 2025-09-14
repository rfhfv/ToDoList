//
//  ToDoListInteractor.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import Foundation

final class ToDoListInteractor: ToDoListInteractorInputProtocol {
    
    weak var output: ToDoListOutputProtocol?
    private let storageManager: CoreDataManagerProtocol
    private let backgroundQueue = DispatchQueue(label: Constants.labelForCoreDate, qos: .userInitiated)
    
    init(coreDataManager: CoreDataManagerProtocol) {
        storageManager = coreDataManager
    }
    
    func fetchTask() {
        backgroundQueue.async { [weak self] in
            let tasks = self?.storageManager.fetchTasks() ?? []
            DispatchQueue.main.async {
                self?.output?.didFetchTasks(tasks)
            }
        }
    }
    
    func loadTasksFromAPI() {
        let isFirstLaunch = UserDefaults.standard.bool(forKey: Constants.hasLoadedTasks)
        if !isFirstLaunch {
            ToDoService().fetchTasks { [weak self]  result in
                switch result {
                case .success(let tasks):
                    self?.backgroundQueue.async {
                        tasks.forEach({ self?.storageManager.createTask($0) })
                        UserDefaults.standard.setValue(true, forKey: Constants.hasLoadedTasks)
                    }
                    DispatchQueue.main.async {
                        self?.output?.didFetchTasks(tasks)
                    }
                case .failure(let error):
                    DispatchQueue.main.async {
                        self?.output?.didFailToFetchTasks(error)
                    }
                }
            }
        }
    }
    
    func ctreateTask(_ task: Task) {
        backgroundQueue.async { [weak self] in
            self?.storageManager.createTask(task)
        }
    }
    
    func updateTask(_ task: Task) {
        backgroundQueue.async { [weak self] in
            self?.storageManager.updateTask(task)
        }
    }
    
    func deleteTask(_ task: Task) {
        backgroundQueue.async { [weak self] in
            self?.storageManager.deleteTask(task)
        }
    }
}
