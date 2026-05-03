//
//  UserListViewModel.swift
//  Api Deta
//
//  Created by ANIL KALICHAPPIDI on 26/01/26.
//

import Foundation

final class UserListViewModel {

    struct Cell {
        let name: String
        let email: String
        let city: String
    }

    private let service: UserServicing

    // Keep the full set and a filtered set
    private(set) var users: [User] = [] {
        didSet {
            allCells = users.map { UserListViewModel.Cell(name: $0.name, email: $0.email, city: $0.address.city) }
            applyFilterIfNeeded()
        }
    }

    private var allCells: [Cell] = []
    private(set) var cells: [Cell] = []

    private var currentQuery: String = "" {
        didSet { applyFilterIfNeeded() }
    }

    var isLoadingChanged: ((Bool) -> Void)?
    var dataChanged: (() -> Void)?
    var errorOccurred: ((String) -> Void)?

    init(service: UserServicing = UserService()) {
        self.service = service
    }

    func fetchUsers() {
        isLoadingChanged?(true)
        service.fetchUsers { [weak self] result in
            guard let self = self else { return }
            self.isLoadingChanged?(false)
            switch result {
            case .success(let users):
                self.users = users
                self.dataChanged?()
            case .failure(let error):
                self.users = []
                self.allCells = []
                self.cells = []
                self.errorOccurred?(error.localizedDescription)
            }
        }
    }

    func user(at index: Int) -> User? {
        guard index >= 0 && index < users.count else { return nil }
        // Map from filtered cell index back to original user index if needed.
        // Since we filter only cells, we need to filter users similarly for correctness:
        if currentQuery.isEmpty {
            return users[index]
        } else {
            // Build filtered users in the same order
            let filteredUsers = users.filter { user in
                let q = currentQuery.lowercased()
                return user.name.lowercased().contains(q)
                || user.email.lowercased().contains(q)
                || user.address.city.lowercased().contains(q)
            }
            guard index < filteredUsers.count else { return nil }
            return filteredUsers[index]
        }
    }

    var numberOfRows: Int { cells.count }

    func updateSearchQuery(_ query: String) {
        currentQuery = query
    }

    private func applyFilterIfNeeded() {
        let q = currentQuery.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if q.isEmpty {
            cells = allCells
        } else {
            cells = allCells.filter { cell in
                cell.name.lowercased().contains(q)
                || cell.email.lowercased().contains(q)
                || cell.city.lowercased().contains(q)
            }
        }
        dataChanged?()
    }
}

