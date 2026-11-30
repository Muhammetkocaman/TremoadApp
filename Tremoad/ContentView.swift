//
//  ContentView.swift
//  Tremoad
//
//  Created by Muhammet emin Kocaman on 27.11.2026.
//

import SwiftUI



struct ContentView: View {

    @State private var earthquakes : [Earthquake] = []

    var body: some View {
        List(earthquakes){ earthquake in
            HStack{
                Text(earthquake.magnitude, format: .number.precision(.fractionLength(1)))
                Text(earthquake.place)

            }
           }
        .listStyle(.plain)

        .task {
            let provider = USGSProvider()
            do{
                earthquakes = try await provider.fetchEarthquakes().filter{$0.magnitude >= 3}
            }catch{
                print("Failed to fetch earthquakes : \(error)")
            }
        }
    }
}

#Preview {
    ContentView()
}
