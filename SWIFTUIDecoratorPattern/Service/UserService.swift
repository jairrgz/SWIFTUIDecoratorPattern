//
//  UserService.swift
//  SWIFTUIDecoratorPattern
//
//  Created by Jair Ramírez-Gaston on 5/03/26.
//

import Foundation

protocol UserService {
    func fetchUsers(completion: @escaping ([User]) -> Void)
}
