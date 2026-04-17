//
//  ImageDownload.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 13/05/2025.
//

import Foundation
import SwiftUI

class ImageDownload: ObservableObject {
    @Published var image: Image?
    func getImage(path: String) {
        if let url = URL(string: "https://image.tmdb.org/t/p/w500/\(path)") {
            URLSession.shared.dataTask(with: url) { data, _, error in
                DispatchQueue.main.async {
                    if let error = error {
                        self.image = nil
                        print(error.localizedDescription)
                    }
                    
                    if let data = data {
                        if let ui = UIImage(data: data) {
                            self.image = Image(uiImage: ui)
                        } else {
                            self.image = nil
                        }
                    }
                }
            }
            .resume()
        } else {
            self.image = nil
        }
    }
}
