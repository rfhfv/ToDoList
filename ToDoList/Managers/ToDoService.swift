//
//  ToDoService.swift
//  ToDoList
//
//  Created by admin on 10.09.2025.
//

import UIKit

enum ToDoServiceError: Error {
    case invalidURL
    case noData
    case decodingError(Error)
    case netwokrError(Error)
    case serverError
    
    var errorDescription: String {
        switch self {
        case .invalidURL:
            return Constants.invalidURL
        case .noData:
            return Constants.noData
        case .decodingError(let error):
            return "\(Constants.decodingError) \(error)"
        case .netwokrError(let error):
            return "\(Constants.networkError) \(error)"
        case .serverError:
            return Constants.serverError
        }
    }
}

final class ToDoService {
    func fetchTasks(completion: @escaping (Result<[Task], Error>) -> Void) {
        guard  let url = URL(string: Constants.urlAPI) else {
            completion(.failure(ToDoServiceError.invalidURL))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(ToDoServiceError.noData))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                completion(.failure(ToDoServiceError.serverError))
                return
            }
            
            do {
                let result = try JSONDecoder().decode(ToDoResponse.self, from: data)
                let tasks = result.todos ?? []
                completion(.success(tasks))
            }
            catch {
                completion(.failure(ToDoServiceError.decodingError(error)))
            }
        }
        task.resume()
    }
}
