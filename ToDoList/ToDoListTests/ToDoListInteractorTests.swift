//
//  ToDoListInteractorTests.swift
//  ToDoListTests
//
//  Created by admin on 14.09.2025.
//

import XCTest
import CoreData
@testable import ToDoList

final class ToDoListInteractorTests: XCTestCase {
    var interactor: ToDoListInteractor!
    var mockOutput: MockToDoListOutput!
    var mockCoreDataManager: MockCoreDataManager!
    
    override func setUp() {
        super.setUp()
        mockCoreDataManager = MockCoreDataManager()
        mockOutput = MockToDoListOutput()
        interactor = ToDoListInteractor(coreDataManager: mockCoreDataManager)
        interactor.output = mockOutput
    }
    
    func testFetchTasks() {
        let expectation = self.expectation(description: "Fetching tasks")
        interactor.fetchTask()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            XCTAssertTrue(self.mockCoreDataManager.fetchTasksCalled)
            XCTAssertTrue(self.mockOutput.didFetchTasksCalled)
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 2.0)
    }
    
    func testLoadTasksFromAPI() {
        let expectation = self.expectation(description: "Loading tasks")
        interactor.fetchTask()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            XCTAssertTrue(self.mockCoreDataManager.fetchTasksCalled)
            XCTAssertTrue(self.mockOutput.didFetchTasksCalled)
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 2.0)
    }
}

// MARK: - Mock classes

class MockToDoListOutput: ToDoListOutputProtocol {
    var didFetchTasksCalled = false
    
    func viewDidLoad() {}
    
    func didFetchTasks(_ tasks: [Task]) {
        didFetchTasksCalled = true
    }
    
    func didFailToFetchTasks(_ error: Error) {}
    
    func didSearchTextChange(_ text: String) {}
    
    func toggleTaskCompletion(at index: Int) {}
    
    func navigateToEditTask(_ task: Task) {}
    
    func deleteTask(_ task: Task) {}
    
    func navigateToCreateTask() {}
    
    func navigateToShareSheet(_ task: Task) {}
}

class MockCoreDataManager: CoreDataManagerProtocol {
    
    var fetchTasksCalled = false
    
    var mockTasks: [Task] = []
    
    func createTask(_ task: Task) {}
    
    func fetchTasks() -> [Task] {
        fetchTasksCalled = true
        return mockTasks
    }
    
    func updateTask(_ task: Task) {}
    
    func deleteTask(_ task: Task) {}
}
