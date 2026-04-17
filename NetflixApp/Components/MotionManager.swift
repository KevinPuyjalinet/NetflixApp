//
//  MotionManager.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 25/04/2025.
//

import Foundation
import CoreMotion

class MotionManager: ObservableObject {
    private var motionManager = CMMotionManager()
    @Published var pitch: CGFloat = 0.0
    @Published var roll: CGFloat = 0.0
    
    init() {
        startUpdates()
    }
    
    private func startUpdates() {
        motionManager.deviceMotionUpdateInterval = 0.0
        motionManager.startDeviceMotionUpdates(to: .main) { motion, _ in
            guard let motion = motion else { return }
            self.pitch = CGFloat(motion.attitude.pitch)
            self.roll = CGFloat(motion.attitude.roll)
        }
    }
}
