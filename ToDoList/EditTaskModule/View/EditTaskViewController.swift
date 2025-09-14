//
//  EditTaskViewController.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import UIKit

final class EditTaskViewController: UIViewController, EditTaskViewInputProtocol {
    var output: EditTaskOutputProtocol?
    private var initialTitle: String = ""
    private var initialDate: String = ""
    private var initialDescription: String = ""
    
    private lazy var titleTextView: UITextView = {
        let title = UITextView()
        title.font = UIFont.systemFont(ofSize: 34, weight: .bold)
        title.backgroundColor = .ypBlack
        title.textColor = .ypWhite
        title.isScrollEnabled = false
        title.delegate = self
        title.textContainer.lineBreakMode = .byTruncatingTail
        title.textContainer.maximumNumberOfLines = 3
        title.translatesAutoresizingMaskIntoConstraints = false
        return title
    }()
    
    private lazy var dateTextField: UITextField = {
        let date = UITextField()
        date.font = UIFont.systemFont(ofSize: 12)
        date.textColor = .ypLightGray
        date.delegate = self
        date.translatesAutoresizingMaskIntoConstraints = false
        return date
    }()
    
    private let descriptionTextView: UITextView = {
        let description = UITextView()
        description.font = UIFont.systemFont(ofSize: 16)
        description.backgroundColor = .ypBlack
        description.textColor = .ypWhite
        description.autocorrectionType = .yes
        description.textContainer.maximumNumberOfLines = 3
        description.translatesAutoresizingMaskIntoConstraints = false
        return description
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        output?.viewDidLoad()
        descriptionTextView.delegate = self
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        guard let title = titleTextView.text,
              let desc = descriptionTextView.text,
              let dateString = dateTextField.text else { return }
        output?.didFinishEditingTask(title, desc, dateString)
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    func setupWithTask(_ task: Task) {
        navigationItem.largeTitleDisplayMode = .never
        navigationController?.navigationBar.tintColor = .ypYellow
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        navigationController?.navigationBar.addGestureRecognizer(tapGesture)
        configViews()
        configConstraints()
        loadTaskData(task)
        
    }
    
    private func configViews() {
        self.navigationController?.setNavigationBarHidden(false, animated: false)
        view.backgroundColor = .ypBlack
        view.addSubview(titleTextView)
        view.addSubview(dateTextField)
        view.addSubview(descriptionTextView)
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            titleTextView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 5),
            titleTextView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            titleTextView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            
            dateTextField.topAnchor.constraint(equalTo: titleTextView.bottomAnchor, constant: 5),
            dateTextField.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            dateTextField.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            
            descriptionTextView.topAnchor.constraint(equalTo: dateTextField.bottomAnchor, constant: 16),
            descriptionTextView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            descriptionTextView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            descriptionTextView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
    private func loadTaskData(_ task: Task) {
        initialTitle = task.todo
        titleTextView.text = task.todo
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = Constants.dateFormat
        
        if let taskDate = task.date {
            let formattedDate = dateFormatter.string(from: taskDate)
            initialDate = formattedDate
            dateTextField.text = formattedDate
        } else {
            initialDate = ""
            dateTextField.text = ""
        }
        
        initialDescription = task.desc ?? ""
        descriptionTextView.text = task.desc
    }
}

// MARK: - UITextViewDelegate

extension EditTaskViewController: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        switch textView {
        case titleTextView:
            if textView.text == initialTitle {
                textView.text = ""
            }
        case descriptionTextView:
            if textView.text == initialDescription {
                textView.text = ""
            }
        default:
            break
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        switch textView {
        case titleTextView:
            if textView.text.isEmpty {
                textView.text = initialTitle
            }
        case descriptionTextView:
            if textView.text.isEmpty {
                textView.text = initialDescription
            }
        default:
            break
        }
    }
}

// MARK: - UITextFieldDelegate

extension EditTaskViewController: UITextFieldDelegate {
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == dateTextField && textField.text == initialDate {
            textField.text = ""
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == dateTextField && (textField.text?.isEmpty ?? true) {
            textField.text = initialDate
        }
    }
}
