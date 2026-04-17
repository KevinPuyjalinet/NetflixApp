//
//  SplashScreenView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 21/05/2025.
//

import SwiftUI
import Lottie

struct SplashScreenView: View {
    @Environment(AppData.self) private var appData
//    @EnvironmentObject var appData: AppData
    @State private var progress: CGFloat = 0.0
    var body: some View {
        ZStack {
            if let jsonURL {
               LottieView {
                       await LottieAnimation.loadedFrom(url: jsonURL)
                   }
                  .playing(.fromProgress(0, toProgress: progress, loopMode: .playOnce))
                  .animationDidFinish { completed in
                      if completed && progress != 0 {
                          DispatchQueue.main.async {
                              appData.isSplashFinished = true
                          }
                      }
                  }
                  .task {
                      try? await Task.sleep(for: .seconds(0.15))
                      progress = 1
                  }
            }
        }
     }
    
    private var jsonURL: URL? {
        if let bundlePath = Bundle.main.path(forResource: "logo", ofType: "json") {
            return URL(filePath: bundlePath)
        }
        return nil
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthViewModel())
        .environmentObject(MovieViewModel())
        .environment(AppData())
        .preferredColorScheme(.dark)
}
