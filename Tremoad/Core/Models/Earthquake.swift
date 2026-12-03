
//  Created by Muhammet emin Kocaman on 30.11.2026
import Foundation
import CoreLocation
struct Earthquake : Identifiable,Hashable {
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

    var coordinate : CLLocationCoordinate2D {
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    func distance(from location: CLLocation)-> Double{
        let earthquakeLocation = CLLocation(latitude: latitude, longitude: longitude)
        let meters = earthquakeLocation.distance(from: location)
        return meters / 1000 
    }

}

enum Severity {
    case minor
    case moderate
    case strong
    case major
}





