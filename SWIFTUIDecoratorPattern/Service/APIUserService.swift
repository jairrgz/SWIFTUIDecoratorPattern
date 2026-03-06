//
//  APIUserService.swift
//  SWIFTUIDecoratorPattern
//
//  Created by Jair Ramírez-Gaston on 5/03/26.
//

// Simula una llamada de red.
class APIUserService: UserService {

    func fetchUsers(completion: @escaping ([User]) -> Void) {
        print("🌐 Fetching users from API")
        let users = [
            User(id: 1, name: "JAIR Ramirez-Gaston"),
            User(id: 2, name: "Donnadony Mollo Quicaño"),
            User(id: 3, name: "Carlos Llerena"),
            User(id: 4, name: "Luis Marca"),
            User(id: 5, name: "Franti Huaman"),
            User(id: 6, name: "Renzo Alvarado"),
            User(id: 6, name: "Josue Maximo Coronel"),
            User(id: 7, name: "Luis Angelo"),
            User(id: 8, name: "Omar Torres"),
            User(id: 9, name: "Daniel Aragon"),
            User(id: 10, name: "Gerald De la Torre"),
            User(id: 11, name: "Josue Alva"),
        ]
        completion(users)
    }

}
