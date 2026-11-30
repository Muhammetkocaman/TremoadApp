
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
}
