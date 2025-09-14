//
//  ViewController.swift
//  ToDoList
//
//  Created by admin on 09.09.2025.
//

import UIKit

class ToDoListViewController: UIViewController, ToDoListViewInputProtocol {
    var output: ToDoListOutputProtocol?
    private var tasks: [Task] = []
    
    private  lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 34, weight: .bold)
        label.text = Constants.tasks
        label.textAlignment = .left
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.searchTextField.backgroundColor = .ypGray
        searchBar.searchTextField.textColor = .ypWhite
        searchBar.searchBarStyle = .minimal
        searchBar.tintColor = .ypWhite
        searchBar.delegate = self
        
        if let textField = searchBar.value(forKey: Constants.searchField) as? UITextField {
            textField.attributedPlaceholder = NSAttributedString(
                string: Constants.search,
                attributes: [.foregroundColor: UIColor.ypLightGray]
            )
            if let iconView = textField.leftView as? UIImageView {
                iconView.tintColor = UIColor.ypLightGray
            }
        }
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        navigationController?.navigationBar.addGestureRecognizer(tapGesture)
        
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        return searchBar
    }()
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.backgroundColor = .ypBlack
        tableView.separatorColor = .ypLightGray
        tableView.separatorStyle = .singleLine
        tableView.separatorInset = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 20)
        tableView.register(TaskTableViewCell.self, forCellReuseIdentifier: Constants.taskCell)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    private lazy var footerView: UIView = {
        let footer = UIView()
        footer.backgroundColor = .ypGray
        footer.translatesAutoresizingMaskIntoConstraints = false
        return footer
    }()
    
    private lazy var labelFooter: UILabel = {
        let label = UILabel()
        label.textColor = .ypWhite
        label.font = UIFont.systemFont(ofSize: 12)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var buttonFooter: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: Constants.squareAndPencil, withConfiguration: UIImage.SymbolConfiguration(scale: .large)), for: .normal)
        button.tintColor = .ypYellow
        button.addTarget(self, action: #selector(didTapButton), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.setNavigationBarHidden(true, animated: false)
        output?.viewDidLoad()
        configViews()
        configConstraints()
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
    
    func configViews() {
        view.backgroundColor = .ypBlack
        view.addSubview(titleLabel)
        view.addSubview(searchBar)
        view.addSubview(tableView)
        view.addSubview(footerView)
        footerView.addSubview(labelFooter)
        footerView.addSubview(buttonFooter)
    }
    
    func configConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant:  20),
            titleLabel.heightAnchor.constraint(equalToConstant: 41),
            
            searchBar.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 5),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            searchBar.heightAnchor.constraint(equalToConstant: 52),
            
            tableView.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 16),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: footerView.topAnchor),
            
            footerView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            footerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            footerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            footerView.heightAnchor.constraint(equalToConstant: 83),
            
            labelFooter.centerYAnchor.constraint(equalTo: footerView.safeAreaLayoutGuide.centerYAnchor),
            labelFooter.centerXAnchor.constraint(equalTo: footerView.safeAreaLayoutGuide.centerXAnchor),
            
            buttonFooter.centerYAnchor.constraint(equalTo: footerView.safeAreaLayoutGuide.centerYAnchor),
            buttonFooter.trailingAnchor.constraint(equalTo: footerView.trailingAnchor, constant:  -20),
            buttonFooter.heightAnchor.constraint(equalToConstant: 68),
            buttonFooter.widthAnchor.constraint(equalToConstant: 28),
        ])
    }
    
    func showTasks(_ tasks: [Task], totalCount: Int) {
        self.tasks = tasks
        tableView.reloadData()
        labelFooter.text = "\(totalCount) Задач"
    }
    
    func showError(_ message: String) {
        let alert = UIAlertController(
            title: Constants.error,
            message: message,
            preferredStyle: .alert
        )
        present(alert, animated: true)
        print(message)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    @objc func didTapButton() {
        output?.navigateToCreateTask()
    }
}

// MARK: - UITableViewDateSource

extension ToDoListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: Constants.taskCell, for: indexPath) as? TaskTableViewCell else { return UITableViewCell() }
        let task = self.tasks[indexPath.row]
        cell.configure(with: task)
        cell.delegate = self
        cell.backgroundColor = .ypBlack
        cell.selectionStyle = .none
        return cell
    }
}

// MARK: - UITableViewDelegate

extension ToDoListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, contextMenuConfigurationForRowAt indexPath: IndexPath, point: CGPoint) -> UIContextMenuConfiguration? {
        let task = tasks[indexPath.row]
        return UIContextMenuConfiguration(identifier: nil, previewProvider: nil, actionProvider: { suggestedActions in
            
            let editAction = UIAction(title: Constants.editAction, image: UIImage(systemName: Constants.squareAndPencil)) { action in
                self.output?.navigateToEditTask(task)
            }
            
            let shareAction = UIAction(title: Constants.shareAcrion, image: UIImage(systemName: Constants.squareAndArrowUp)) { action in
                self.output?.navigateToShareSheet(task)
            }
            
            let deleteAction = UIAction(title: Constants.deleteAction, image: UIImage(systemName: Constants.trash), attributes: .destructive) { action in
                self.tasks.remove(at: indexPath.row)
                tableView.deleteRows(at: [indexPath], with: .automatic)
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: {
                    self.output?.deleteTask(task)
                })
            }
            return UIMenu(title: "", children: [editAction, shareAction, deleteAction])
            
        })
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: false)
        output?.navigateToEditTask(tasks[indexPath.row])
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: Constants.deleteAction) { [weak self] _, _, complete in
            guard let self = self else { return }
            let taskFoeDelete = self.tasks[indexPath.row]
            self.tasks.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: {
                self.output?.deleteTask(taskFoeDelete)
            })
        }
        deleteAction.backgroundColor = .ypRed
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
}

// MARK: - TaskTableViewCellDelegate

extension ToDoListViewController: TaskTableViewCellDelegate {
    func didToggleTaskCompletion(at cell: TaskTableViewCell) {
        guard let indexPath = tableView.indexPath(for: cell) else { return }
        tasks[indexPath.row].completed.toggle()
        tableView.reloadRows(at: [indexPath], with: .automatic)
        output?.toggleTaskCompletion(at: indexPath.row)
    }
}

// MARK: - UISearchBarDelegate

extension ToDoListViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        output?.didSearchTextChange(searchText)
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}
