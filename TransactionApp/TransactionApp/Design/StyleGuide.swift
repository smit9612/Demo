import SwiftUI
import UIKit

enum StyleGuide {
    enum Size {
        static let dp8: CGFloat = 8
    }

    enum Color {
        static let lightGray = UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1)
        static let newNeutralsLightGrey = UIColor(red: 0.93, green: 0.93, blue: 0.94, alpha: 1)
    }
}

enum ElevationLevel {
    case low
    case medium
    case high
}
