//
//  ListView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 29/04/2025.
//

import SwiftUI

struct ContinueWatchingView: View {
    @EnvironmentObject var movieViewModel: MovieViewModel
    var movie: [MovieData] = allMovie
    var body: some View {
            VStack {
                HStack {
                    Text("CONTINUE")
                    Text("WATCHING")
                        .bold()
                    Image(systemName: "chevron.right")
                        .resizable()
                        .frame(width: 5, height: 10)
                    Spacer()
                }
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(movieViewModel.movie.filter { $0.category == .continueWatching }, id: \.id) { movie in
                                NavigationLink {
                                    MovieDetailView(movie: movie)
                                        .navigationBarBackButtonHidden()
                                } label: {
                                    ZStack(alignment: .bottom) {
                                        Image("\(movie.image)")
                                                .resizable()
                                                .frame(width: 100, height: 150)
                                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                                .foregroundColor(.gray)
                                            
                                            ZStack {
                                                UnevenRoundedRectangle(bottomLeadingRadius: 10, bottomTrailingRadius: 10)
                                                    .frame(width: 100, height: 28)
                                                    .foregroundStyle(.ultraThinMaterial)
                                                
                                                VStack {
                                                    ZStack {
                                                        Rectangle()
                                                            .frame(width: 100, height: 2)
                                                            .foregroundStyle(.white)
                                                        HStack {
                                                            
                                                            Rectangle()
                                                                .frame(width: movie.progress * 100, height: 2)
                                                                .foregroundStyle(.red)
                                                            Spacer()
                                                        }
                                                    }
                                                    Spacer(minLength: 0)
                                                }
                                                .frame(height: 28)
                                                
                                                HStack {
                                                    Text(movie.isMovie ? "Resume" : "S\(movie.season) : EP\(movie.episode)")
                                                        .font(.caption)
                                                        .foregroundStyle(.white)
                                                    Image(systemName:"play.circle")
                                                        .foregroundStyle(.white)
                                                    
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        .padding(.leading)
    }
}

#Preview {
    ContinueWatchingView()
        .environmentObject(MovieViewModel())
}
