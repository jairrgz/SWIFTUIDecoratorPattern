//
//  LoggingUserService.swift
//  SWIFTUIDecoratorPattern
//
//  Created by Jair Ramírez-Gaston on 5/03/26.
//

// LoginDecorator: Que agrega comportamiento sin modificar APIUserService
class LoggingUserService: UserServiceDecorator {

    override func fetchUsers(completion: @escaping ([User]) -> Void) {
        print("🪵 LOG: Fetch users started")
        super.fetchUsers { users in
            print("🪵 LOG: Received \(users.count) users")
            completion(users)
        }
    }
}
