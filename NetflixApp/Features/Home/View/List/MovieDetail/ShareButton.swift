//
//  ShareButton.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 15/05/2025.
//

import SwiftUI
import CoreHaptics

struct ShareButton: View {
    @Binding var isLiked: Bool
    @Binding var isFavorite: Bool
    @Binding var showSheet: Bool
    var movie: MovieData
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .frame(width: 285, height: 45)
                .foregroundStyle(.ultraThinMaterial)
            
            HStack(spacing: 35) {
                //Share Button
                ShareLink(item: movie.cover) {
                    Image(systemName: "square.and.arrow.up")
                        .font(.title2)
                        .foregroundStyle(.white)
                }
                    //Like Button
                    Button {
                            isLiked.toggle()
                    } label: {
                        if #available(iOS 18.0, *) {
                            Image(systemName: isLiked ? "hand.thumbsup.fill" : "hand.thumbsup")
                                .font(.title2)
                                .foregroundStyle(.white)
                                .contentTransition(.symbolEffect(.replace.magic(fallback: .downUp.byLayer), options: .nonRepeating))
                        } else {
                            // Fallback on earlier versions
                            Image(systemName: isLiked ? "hand.thumbsup.fill" : "hand.thumbsup")
                                .font(.title2)
                                .foregroundStyle(.white)
                                .animation(.easeInOut(duration: 0.3), value: isLiked)
                        }
                    }
                    //Play Button
                    Image(systemName: "play")
                        .font(.title2)
                    //Fav Button
                    Button {
                        withAnimation(.spring(duration: 0.2)) {
                            isFavorite.toggle()
                        }
                        returnHaptic()
                        showSheet.toggle()
                        toggleFavorite()
                    } label: {
                        Image(systemName: isFavorite ? "checkmark" : "plus")
                            .font(.title2)
                            .foregroundStyle(.white)
                            
                    }.sheet(isPresented: $showSheet) {
                        Text(isFavorite ? "Added to favorites" : "Delete to favorites")
                            .presentationDetents([.height(40)])
                    }
                    //Download Button
                    Image(systemName: "arrow.down.to.line")
                        .font(.title2)
            }
        }.offset(y: 140)
    }
    private func toggleFavorite() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            showSheet = false
        }
    }
    private func returnHaptic() {
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(.success)
    }
}
