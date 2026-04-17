//
//  HomeViewModel.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 09/05/2025.
//

import Foundation
import SwiftUI
import PhotosUI

class HomeViewModel: ObservableObject {
    //MARK: Property
    @Published var selectedImage: Image?
    @Published var photoItem: [PhotosPickerItem] = []
    @Published var errorString: String?
    @Published var isShowingEditProfileView: Bool = false
    
    func fetchPhotos() {
        if let first = photoItem.first {
            first.loadTransferable(type: Data.self) { result in
                DispatchQueue.main.async {
                    self.selectedImage = nil
                    self.errorString = nil
                    switch result {
                    case .failure(let error):
                        self.errorString = String(describing: error)
                    case .success(let data): self.convertDataToImage(data)
                    }
                }
            }
        }
    }
    
    func convertDataToImage(_ data: Data?) {
        guard let data = data else { return }
        guard let img = UIImage(data: data) else { return }
        let imageFinal: Image = Image(uiImage: img)
        self.selectedImage = imageFinal
    }
}


