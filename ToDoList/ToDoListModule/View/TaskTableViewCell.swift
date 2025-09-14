//
//  TaskTableViewCell.swift
//  ToDoList
//
//  Created by admin on 11.09.2025.
//

import UIKit

final class TaskTableViewCell: UITableViewCell {
    weak var delegate: TaskTableViewCellDelegate?
    
    private let titleLabel: UILabel = {
        let titleLabel = UILabel()
        titleLabel.textColor = .white
        titleLabel.font = UIFont.systemFont(ofSize: 18)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        return titleLabel
    }()
    
    private let descriptionLabel: UILabel = {
        let descriptionLabel = UILabel()
        descriptionLabel.textColor = .white
        descriptionLabel.font = UIFont.systemFont(ofSize: 12)
        descriptionLabel.numberOfLines = 2
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        return descriptionLabel
    }()
    
    private let dateLabel: UILabel = {
        let dateLabel = UILabel()
        dateLabel.textColor = .ypLightGray
        dateLabel.font = UIFont.systemFont(ofSize: 12)
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        return dateLabel
    }()
    
    private let checkmark: UIView = {
        let checkmark = UIView()
        checkmark.layer.cornerRadius = 12
        checkmark.layer.borderColor = UIColor.ypLightGray.cgColor
        checkmark.layer.borderWidth = 1
        checkmark.translatesAutoresizingMaskIntoConstraints = false
        return checkmark
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configViews()
        configConstraints()
        addCheckmarkTapGesture()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configViews() {
        contentView.addSubview(titleLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(dateLabel)
        contentView.addSubview(checkmark)
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            checkmark.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            checkmark.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            checkmark.heightAnchor.constraint(equalToConstant: 25),
            checkmark.widthAnchor.constraint(equalToConstant: 25),
            
            titleLabel.centerYAnchor.constraint(equalTo: checkmark.centerYAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: checkmark.trailingAnchor, constant: 10),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            dateLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 8),
            dateLabel.leadingAnchor.constraint(equalTo: descriptionLabel.leadingAnchor),
            dateLabel.trailingAnchor.constraint(equalTo: descriptionLabel.trailingAnchor),
            dateLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
    }
    
    private func addCheckmarkTapGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleCheckmarkTap))
        checkmark.addGestureRecognizer(tapGesture)
        checkmark.isUserInteractionEnabled = true
    }
    
    @objc func handleCheckmarkTap() {
        delegate?.didToggleTaskCompletion(at: self)
    }
    
    func configure(with task: Task) {
        let attributedString = NSAttributedString(
            string: task.todo,
            attributes: [
                .strikethroughStyle: task.completed ? NSUnderlineStyle.single.rawValue : 0,
                .foregroundColor: task.completed ? UIColor.lightGray : UIColor.ypWhite
            ]
        )
        
        titleLabel.attributedText = attributedString
        
        descriptionLabel.text = task.desc
        descriptionLabel.textColor = task.completed ? .ypLightGray : .ypWhite
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = Constants.dateFormat
        let formattedDate = dateFormatter.string(from: task.date ?? Date())
        dateLabel.text = formattedDate
        
        updateCheckmark(isCompleted: task.completed)
    }
    
    private func updateCheckmark(isCompleted: Bool) {
        checkmark.layer.sublayers?.removeAll()
        
        if isCompleted {
            let path = UIBezierPath()
            path.move(to: CGPoint(x: 6, y: 12))
            path.addLine(to: CGPoint(x: 11, y: 18))
            path.addLine(to: CGPoint(x: 20, y: 8))
            
            let checkmarkLayer = CAShapeLayer()
            checkmarkLayer.path = path.cgPath
            checkmarkLayer.strokeColor = UIColor.ypYellow.cgColor
            checkmarkLayer.lineWidth = 1
            checkmarkLayer.fillColor = UIColor.clear.cgColor
            checkmarkLayer.lineCap = .round
            checkmarkLayer.lineJoin = .round
            
            checkmark.layer.addSublayer(checkmarkLayer)
            checkmark.layer.borderWidth = 1
            checkmark.layer.borderColor = UIColor.ypYellow.cgColor
        } else {
            checkmark.layer.borderColor = UIColor.ypLightGray.cgColor
        }
    }
}
