//
//  SWIFTUIDecoratorPatternApp.swift
//  SWIFTUIDecoratorPattern
//
//  Created by Jair Ramírez-Gaston on 5/03/26.
//

import SwiftUI

@main
struct SWIFTUIDecoratorPatternApp: App {
    var body: some Scene {
        WindowGroup {
            let apiService = APIUserService()
            let loggingService = LoggingUserService(apiService: apiService)
            let viewModel = UsersViewModel(service: loggingService)
            UsersView(viewModel: viewModel)
        }
    }
}
