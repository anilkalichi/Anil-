//
//  UserTableViewCell.swift
//  Api Deta
//
//  Created by ANIL KALICHAPPIDI on 26/01/26.
//

import UIKit

final class UserTableViewCell: UITableViewCell {
    static let reuseID = "UserTableViewCell"

    private let nameLabel = UILabel()
    private let emailLabel = UILabel()
    private let cityLabel = UILabel()
    private let stack = UIStackView()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    private func setupUI() {
        selectionStyle = .none
        nameLabel.font = UIFont.preferredFont(forTextStyle: .headline)
        emailLabel.font = UIFont.preferredFont(forTextStyle: .subheadline)
        emailLabel.textColor = .secondaryLabel
        cityLabel.font = UIFont.preferredFont(forTextStyle: .footnote)
        cityLabel.textColor = .tertiaryLabel

        stack.axis = .vertical
        stack.spacing = 4
        stack.translatesAutoresizingMaskIntoConstraints = false

        [nameLabel, emailLabel, cityLabel].forEach { stack.addArrangedSubview($0) }
        contentView.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }

    func configure(with cell: UserListViewModel.Cell) {
        nameLabel.text = cell.name
        emailLabel.text = cell.email
        cityLabel.text = cell.city
    }
}
