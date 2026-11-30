//
//  USGSProvider.swift
//  Tremoad
//
//  Created by Muhammet emin Kocaman on 30.11.2026.
//

import Foundation


struct USGSProvider {
   private let usgsURL = URL(string: "https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/all_day.geojson")!

    func fetchEarthquakes() async throws ->[Earthquake] {
        let (data,_) = try await URLSession.shared.data(from: usgsURL)
        let feed = try JSONDecoder().decode(USGSFeedDTO.self, from: data)
        return feed.features.compactMap{$0.toEarthquake()}
    }
}
