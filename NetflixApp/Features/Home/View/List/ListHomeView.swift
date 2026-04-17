//
//  ListHomeView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 29/04/2025.
//

import SwiftUI

struct ListHomeView: View {
    @EnvironmentObject var movieViewModel: MovieViewModel
//    var movie: MovieData
    var body: some View {
        VStack(spacing: 20) {
            //Continue List Watching
            ContinueWatchingView()
            //My List
            MyListView()
            //Netflix Orignal List
            NetflixOriginalListView()
        }
    }
}

#Preview {
    ListHomeView()
        .environmentObject(MovieViewModel())
}
