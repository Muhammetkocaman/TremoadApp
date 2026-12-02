import SwiftUI


enum MagnitudeFilter : CaseIterable {
    case all
    case twoAndHalfPlus
    case fourAndHalfPlus

    var title : String {
        switch self {
        case .all:
            return "All"
        case .fourAndHalfPlus :
            return "4.5+"
        case .twoAndHalfPlus :
            return "2.5+"

        }
    }
    var minimum : Double {
        switch self {
        case .all:
            return 0
        case .twoAndHalfPlus :
            return 2.5
        case .fourAndHalfPlus :
            return 4.5


        }

    }

}


