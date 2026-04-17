//
//  RunAfter.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 27/05/2025.
//

import Foundation

func RunAfter(_ second: Double, action: @escaping () -> Void) {
    DispatchQueue.main.asyncAfter(deadline: .now() + second) {
        action()
    }
}
