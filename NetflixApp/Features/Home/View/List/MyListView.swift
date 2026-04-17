//
//  MyListView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 30/04/2025.
//

import SwiftUI

struct MyListView: View {
    @EnvironmentObject var movieViewModel: MovieViewModel
    var body: some View {
        VStack {
            HStack {
                Text("MY")
                Text("LIST")
                    .bold()
                Image(systemName: "chevron.right")
                    .resizable()
                    .frame(width: 5, height: 10)
                Spacer()
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(movieViewModel.movie.filter { $0.category == .myList }, id: \.id) { myList in
                            ZStack(alignment: .bottom) {
                                NavigationLink {
                                    MovieDetailView(movie: myList)
                                        .navigationBarBackButtonHidden()
                                } label: {
//                                    Image(myList.image)
//                                    .resizable()
//                                    .frame(width: 70, height: 100)
//                                    .clipShape(RoundedRectangle(cornerRadius: 10))
//                                    .foregroundColor(.gray)
                                    RoundedRectangle(cornerRadius: 10)
                                        .frame(width: 70, height: 100)
                                        .foregroundStyle(.white)
                                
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
    MyListView()
        .environmentObject(MovieViewModel())
}
