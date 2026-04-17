//
//  AdaptativeReader.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 25/04/2025.
//

import SwiftUI

struct AdaptativeReader<Content: View>: View {
    
    let content: () -> Content
    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }
    
    var body: some View {
        ZStack {
            GeometryReader { geometry in
                self.content()
            }
            .edgesIgnoringSafeArea(.all)
        }
    }
}
