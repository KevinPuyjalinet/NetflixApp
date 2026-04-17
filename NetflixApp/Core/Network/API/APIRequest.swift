//
//  APIRequest.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 13/05/2025.
//

import Foundation

class APIRequest: ObservableObject {
    @Published var results: [Movie] = []
    let baseURLString = "https://api.themoviedb.org/3/discover/movie?language=fr"
    let apiKey = "api_key=3dfa6cf8ddd9842ab154bce3dc53cd92"

    func CallAPI() {
        let url = baseURLString + apiKey
        if let urlString = URL(string: url) {
            print(urlString)
            URLSession.shared.dataTask(with: urlString) { (data, _, error) in
                DispatchQueue.main.async {
                   if let error = error {
                       self.results = []
                       print(error.localizedDescription)
                    }
                    
                    if let data = data {
                        do {
                            let json = try JSONDecoder().decode(APIResults.self, from: data)
                            self.results = json.results
                            print(json)
                        } catch {
                            self.results = []
                            print("Error parsing JSON: \(error.localizedDescription)")
                        }
                    }
                }
            }
        }
    }
}
