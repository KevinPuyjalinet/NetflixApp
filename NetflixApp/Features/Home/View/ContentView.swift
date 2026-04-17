//
//  ContentView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 22/04/2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var movieViewModel: MovieViewModel
    @Environment(AppData.self) var appData
    var body: some View {
        AuthView()
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthViewModel())
        .environmentObject(MovieViewModel())
        .environment(AppData())
}
