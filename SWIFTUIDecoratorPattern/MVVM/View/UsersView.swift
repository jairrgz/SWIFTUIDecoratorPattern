//
//  UsersView.swift
//  SWIFTUIDecoratorPattern
//
//  Created by Jair Ramírez-Gaston on 5/03/26.
//

import SwiftUI

struct UsersView: View {

    var viewModel: UsersViewModel

    var body: some View {
        List(viewModel.users) { user in
            Text(user.name)
        }
        .onAppear {
            viewModel.loadUsers()
        }
    }

}

#Preview {
    UsersView(viewModel: UsersViewModel(service: APIUserService()))
}
