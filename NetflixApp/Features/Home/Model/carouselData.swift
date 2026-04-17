//
//  carouselData.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 25/04/2025.
//

import Foundation

struct CarouselData: Identifiable {
    var id: UUID = .init()
    var poster: String
}

var carouselDataArray: [CarouselData] = [
    CarouselData(poster: "Netflix_SquidGame"),
    CarouselData(poster: "Netflix_StrangerThings"),
    CarouselData(poster: "Netflix_ThamLuang")
]
