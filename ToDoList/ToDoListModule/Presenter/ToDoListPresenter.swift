//
//  ToDoListPresenter.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import Foundation

final class ToDoListPresenter: ToDoListOutputProtocol, EditTaskDelegate {
    
    weak var view: ToDoListViewInputProtocol?
    var interactor: ToDoListInteractorInputProtocol?
    var router: ToDoListRouterInputProtocol?
    
    private var filteredTasks: [Task] = []
    private var isSearchActivate: Bool = false
    
    private var tasks: [Task] = [] {
        didSet {
            updateView()
        }
    }
    
    func viewDidLoad() {
        view?.configViews()
        interactor?.loadTasksFromAPI()
        interactor?.fetchTask()
    }
    
    private func updateView() {
        let tasksForDisplay = isSearchActivate ? filteredTasks : tasks
        view?.showTasks(tasksForDisplay, totalCount: tasks.count)
    }
    
    func didFetchTasks(_ tasks: [Task]) {
        self.tasks = tasks.reversed()
    }
    
    func didFailToFetchTasks(_ error: Error) {
        if let tasksFetchError = error as? ToDoServiceError {
            view?.showError("Failed to load tasks: \(tasksFetchError.errorDescription)")
        } else {
            view?.showError("Failed to load tasks: \(error.localizedDescription)")
        }
    }
    
    func didSearchTextChange(_ text: String) {
        isSearchActivate = !text.isEmpty
        filteredTasks = isSearchActivate ? tasks.filter {
            $0.todo.lowercased().contains(text.lowercased()) } : []
        updateView()
    }
    
    func toggleTaskCompletion(at index: Int) {
        if isSearchActivate {
            let taskID = filteredTasks[index].id
            guard let originalIndex = tasks.firstIndex(where: { $0.id == taskID }) else { return }
            tasks[originalIndex].completed.toggle()
            filteredTasks[index].completed.toggle()
        } else {
            tasks[index].completed.toggle()
        }
        interactor?.updateTask(tasks[index])
        updateView()
    }
    
    func navigateToCreateTask() {
        let id = Int(UUID().uuidString.prefix(8), radix: 16) ?? 0
        let newTask = Task(id: id, todo: Constants.title, desc: Constants.desc, completed: false, userId: id)
        tasks.insert(newTask, at: 0)
        interactor?.ctreateTask(newTask)
        router?.presentTaskDetail(newTask, self)
        
    }
    
    func navigateToEditTask(_ task: Task) {
        router?.presentTaskDetail(task, self)
    }
    
    func deleteTask(_ task: Task) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks.remove(at: index)
        if isSearchActivate {
            guard let filteredIndex = filteredTasks.firstIndex(where: { $0.id == task.id}) else { return }
            filteredTasks.remove(at: filteredIndex)
            updateView()
        }
        interactor?.deleteTask(task)
    }
    
    func navigateToShareSheet(_ task: Task) {
        let itemsToShare = [task.todo]
        router?.presentShareSheet(items: itemsToShare)
    }
    
    func didEditTask(_ task: Task) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[index] = task
        interactor?.updateTask(tasks[index])
        updateView()
    }
}
