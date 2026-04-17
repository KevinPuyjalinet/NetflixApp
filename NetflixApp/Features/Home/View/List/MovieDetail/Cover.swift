//
//  Cover.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 15/05/2025.
//

import SwiftUI

struct Cover: View {
    @Environment(\.dismiss) var dismiss
    var movie: MovieData
    var body: some View {
        ZStack(alignment: .topLeading) {
            VStack {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .frame(width: 35, height: 35)
                                    .foregroundStyle(Color.black)
                                
                        )
                    }
                }
            }
        }
        .padding(.bottom, 180)
        .padding(.trailing, 275)
        .zIndex(1)
        
        if movie.cover.isEmpty {
            Text("Cover not found")
                .bold()
        } else {
            Image(movie.cover)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: 300)
                .clipped()
                .mask(LinearGradient(gradient:
                                        Gradient(
                                            colors:
                                                [Color.black,
                                                 Color.black,
                                                 Color.clear]),
                                     startPoint: .top,
                                     endPoint: .bottom))
        }
    }
}
