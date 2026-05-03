//
//  UserDetailViewController.swift
//  Api Deta
//
//  Created by ANIL KALICHAPPIDI on 26/01/26.
//

import UIKit

final class UserDetailViewController: UIViewController {

    private let viewModel: UserDetailViewModel

    private let stack = UIStackView()
    private let nameLabel = UILabel()
    private let usernameLabel = UILabel()
    private let emailLabel = UILabel()
    private let phoneLabel = UILabel()
    private let websiteLabel = UILabel()
    private let addressTitleLabel = UILabel()
    private let addressLabel = UILabel()
    private let scrollView = UIScrollView()
    private let contentView = UIView()

    init(viewModel: UserDetailViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "User Detail"
        view.backgroundColor = .systemBackground
        setupUI()
        populate()
    }

    private func setupUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])

        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false

        [nameLabel, usernameLabel, emailLabel, phoneLabel, websiteLabel, addressTitleLabel, addressLabel].forEach {
            $0.numberOfLines = 0
        }
        addressTitleLabel.font = UIFont.preferredFont(forTextStyle: .headline)
        addressTitleLabel.text = "Address"

        contentView.addSubview(stack)
        [nameLabel, usernameLabel, emailLabel, phoneLabel, websiteLabel, addressTitleLabel, addressLabel].forEach { stack.addArrangedSubview($0) }

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }

    private func populate() {
        nameLabel.text = "Name: \(viewModel.name)"
        usernameLabel.text = "Username: \(viewModel.username)"
        emailLabel.text = "Email: \(viewModel.email)"
        phoneLabel.text = "Phone: \(viewModel.phone)"
        websiteLabel.text = "Website: \(viewModel.website)"
        addressLabel.text = "\(viewModel.street)\n\(viewModel.city)\n\(viewModel.zipcode)"
    }
}
