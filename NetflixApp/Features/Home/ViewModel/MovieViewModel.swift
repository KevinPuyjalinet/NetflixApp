//
//  MovieViewModel.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 30/04/2025.
//

import Foundation

class MovieViewModel: ObservableObject {
    @Published var movie: [MovieData] = allMovie
}
