//
//  NetflixAppApp.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 22/04/2025.
//

import SwiftUI

@main
struct NetflixApp: App {
    @StateObject var viewModel = AuthViewModel()
    @StateObject var movieViewModel = MovieViewModel()
//    @StateObject var apiRequest = APIRequest()
    var appData: AppData = .init()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(movieViewModel)
                .environmentObject(viewModel)
//                .environmentObject(apiRequest)
                .environment(appData)
                .preferredColorScheme(.dark)
                
        }
    }
}
