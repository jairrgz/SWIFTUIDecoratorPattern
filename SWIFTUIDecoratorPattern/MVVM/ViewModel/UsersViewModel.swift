//
//  UsersViewModel.swift
//  SWIFTUIDecoratorPattern
//
//  Created by Jair Ramírez-Gaston on 5/03/26.
//

import SwiftUI
import Observation

@Observable
final class UsersViewModel {

    var users: [User] = []

    private let service: UserService

    init(service: UserService) {
        self.service = service
    }

    func loadUsers() {
        service.fetchUsers { [weak self] users in
            DispatchQueue.main.async {
                self?.users = users
            }
        }
    }

}
