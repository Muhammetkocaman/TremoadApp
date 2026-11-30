
//  Created by Muhammet emin Kocaman on 30.11.2026
import Foundation

struct Earthquake : Identifiable {
    let id: String
    let place: String
    let magnitude: Double
    let latitude: Double
    let longitude: Double
    let depthKm: Double
    let date: Date

    var severity: Severity {              
        if magnitude >= 6 {
            return .major
        } else if magnitude >= 5 {
            return .strong
        } else if magnitude >= 4 {
            return .moderate
        } else {
            return .minor
        }
    }
}

enum Severity {
    case minor
    case moderate
    case strong
    case major
}





