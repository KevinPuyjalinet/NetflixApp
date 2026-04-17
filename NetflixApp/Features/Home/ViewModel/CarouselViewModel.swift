//
//  CarouselViewModel.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 25/04/2025.
//

import Foundation

class CarouselViewModel: ObservableObject {
    @Published var carouselItems: [CarouselData] = carouselDataArray
    @Published var selectedIndex: Int = 1
}
