//
//  CarouselView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 25/04/2025.
//

import SwiftUI

struct CarouselView: View {
    @StateObject var viewModel = CarouselViewModel()
    var body: some View {
                TabView(selection: $viewModel.selectedIndex) {
                    ForEach(viewModel.carouselItems.indices, id: \.self) { index in
                        let item = viewModel.carouselItems[index]
                            Image(item.poster)
                                .resizable()
                                .frame(width: 350, height: 200)
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                                .scaleEffect(viewModel.selectedIndex == index ? 1.1 : 1)
                                .animation(.easeInOut(duration: 0.3))
                                .padding()
                                .clipped()
                                .tag(index)
                            
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            .frame(height: 250)
    }
}

#Preview {
    CarouselView()
}
