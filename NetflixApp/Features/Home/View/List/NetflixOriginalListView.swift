//
//  NetflixOriginalListView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 30/04/2025.
//

import SwiftUI

struct NetflixOriginalListView: View {
    @EnvironmentObject var movieViewModel: MovieViewModel
    var body: some View {
        VStack {
            HStack {
                Text("NETFLIX")
                    .bold()
                Text("ORIGINAL")
                Image(systemName: "chevron.right")
                    .resizable()
                    .frame(width: 5, height: 10)
                Spacer()
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(movieViewModel.movie.filter { $0.category == .netflixOriginal }, id: \.id) { netflix in
                            ZStack(alignment: .bottom) {
                                
                                NavigationLink {
                                    MovieDetailView(movie: netflix)
                                        .navigationBarBackButtonHidden()
                                } label: {
                                    Image(netflix.image)
                                    .resizable()
                                    .frame(width: 70, height: 100)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                    .foregroundColor(.gray)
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
    NetflixOriginalListView()
        .environmentObject(MovieViewModel())
}
