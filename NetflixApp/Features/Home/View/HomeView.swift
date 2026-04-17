//
//  HomeView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 25/04/2025.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var viewModel: AuthViewModel
//    var movie: MovieData
    var body: some View {
        NavigationStack {
                //Header
                HeaderView()
                //Carousel
                CarouselView()
                //List
                ListHomeView()
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AuthViewModel())
        .environmentObject(MovieViewModel())
}
