//
//  UserDetailViewModel.swift
//  Api Deta
//
//  Created by ANIL KALICHAPPIDI on 26/01/26.
//

import Foundation

final class UserDetailViewModel {
    private let user: User

    init(user: User) {
        self.user = user
    }

    var name: String { user.name }
    var username: String { user.username }
    var email: String { user.email }
    var phone: String { user.phone }
    var website: String { user.website }
    var addressLine: String { "\(user.address.street), \(user.address.city), \(user.address.zipcode)" }
    var street: String { user.address.street }
    var city: String { user.address.city }
    var zipcode: String { user.address.zipcode }
}
