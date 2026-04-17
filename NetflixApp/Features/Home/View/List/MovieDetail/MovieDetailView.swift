//
//  MovieDetailView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 02/05/2025.
//

import Foundation
import SwiftUI

struct MovieDetailView: View {
//    @EnvironmentObject var movieViewModel: MovieViewModel
    @EnvironmentObject var apiRequest: APIRequest
    @Environment(\.dismiss) var dismiss
    @State var isLiked: Bool = false
    @State private var isExpanded: Bool = false
    @State var isFavorite: Bool = false
    @State var showSheet: Bool = false
    var movie: MovieData
    var body: some View {
        VStack {
            //MARK: - HEADER
            ZStack {
                Cover(movie: movie)
                //MARK: - BUTTONS
                ShareButton(isLiked: $isLiked, isFavorite: $isFavorite, showSheet: $showSheet, movie: movie)
            }
                //MARK: - DESCRIPTION
                DescriptionDetail(movie: movie)
        }
        .frame(maxWidth: 450)
//        .padding(.horizontal)
        .ignoresSafeArea()
    }
}

#Preview {
    MovieDetailView(movie: MovieData(title: "Jurasic World", image: "Jurasic World", cover: "jurassic world", desc: "L'île Nublar accueille maintenant un parc thématique complètement fonctionnel sur les dinosaures, appelé Jurassic World. Après dix ans d'opération et un nombre de visiteurs en chute libre, une nouvelle attraction est créée dans le but d'attirer d'autres curieux, mais les résultats ne sont pas exactement ceux auxquels l'organisation s'attendait...", year: "2015", note: "78", category: .continueWatching, progress: 0, isMovie: true, season: 0, episode: 0))
}
