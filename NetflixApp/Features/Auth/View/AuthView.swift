//
//  AuthView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 22/04/2025.
//

import SwiftUI

struct AuthView: View {
    @EnvironmentObject var viewModel: AuthViewModel
//    @EnvironmentObject var appData: AppData
    @Environment(AppData.self) var appData
    
    var body: some View {
        ZStack {
            if !appData.isSplashFinished {
                    SplashScreenView()
            } else if viewModel.isSuccessLog {
                HomeView()
            } else {
                LoginView()
            }
        }.animation(.easeInOut(duration: 0.3), value: appData.isSplashFinished)
         .animation(.easeInOut(duration: 0.3), value: viewModel.isSuccessLog)
    }
}

#Preview {
    AuthView()
        .environmentObject(AuthViewModel())
        .environmentObject(MovieViewModel())
        .environment(AppData())
        .preferredColorScheme(.dark)
}
