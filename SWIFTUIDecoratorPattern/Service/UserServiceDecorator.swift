//
//  UserServiceDecorator.swift
//  SWIFTUIDecoratorPattern
//
//  Created by Jair Ramírez-Gaston on 5/03/26.
//

// Decorator Base que envuelve el servicio original
class UserServiceDecorator: UserService {

    private let apiService: UserService

    init(apiService: UserService) {
        self.apiService = apiService
    }

    func fetchUsers(completion: @escaping ([User]) -> Void) {
        apiService.fetchUsers(completion: completion)
    }
}
