//
//  DescriptionDetail.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 15/05/2025.
//

import SwiftUI

struct DescriptionDetail: View {
    var movie: MovieData
    let lineLimit: Int = 3
    @State private var isExpanded: Bool = false
    var body: some View {
        VStack {
            HStack(spacing: 15) {
                Text("\(movie.note)% match")
                    .foregroundStyle(movie.note >= "80" ? .green : .yellow)
                    .bold()
                Text(movie.year)
                Text("15")
                    .foregroundStyle(.black)
                    .background(RoundedRectangle(cornerRadius: 2)
                    .frame(width: 25, height: 20))
                Text("1h34m")
                Spacer()
            }.padding(.top, 35)
             .padding(.bottom, 5)
             .padding(.leading, 20)
                Text(movie.desc)
                    .lineLimit(isExpanded ? nil : lineLimit)
                    .padding(.horizontal)
                    .padding(.bottom)
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.leading)
                HStack {
                    Spacer()
                    Text(isExpanded ? "Read less" : "Read more")
                        .font(.caption)
                        .bold()
                        .padding(.trailing, 20)
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                isExpanded.toggle()
                            }
                        }
                }
            Rectangle()
                .frame(width: 350, height: 0.5)
        }
        .padding()
        Spacer()
    }
}
