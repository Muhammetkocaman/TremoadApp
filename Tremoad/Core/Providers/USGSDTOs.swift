//
//  USGSDTOs.swift
//  Tremoad
//
//  Created by Muhammet emin Kocaman on 30.11.2026.
//

import Foundation



struct USGSFeedDTO: Codable {
    let features: [USGSFeatureDTO]
}



struct USGSFeatureDTO: Codable {
    let id: String
    let properties: USGSPropertiesDTO
    let geometry: USGSGeometryDTO

    func toEarthquake() -> Earthquake? {
        guard geometry.coordinates.count >= 3  else {
            return nil
        }
        guard let mag = properties.mag  else { return nil }
        return Earthquake(
            id : id,
            place: properties.place ?? "Unknown location",
            magnitude: mag,
            latitude: geometry.coordinates[1],
            longitude: geometry.coordinates[0],
            depthKm: geometry.coordinates[2],
            date: Date(timeIntervalSince1970: Double(properties.time) / 1000)
        )
    }
}




struct USGSPropertiesDTO: Codable {
    let mag: Double?
    let place: String?
    let time: Int
}



struct USGSGeometryDTO: Codable {
    let coordinates: [Double]
}
