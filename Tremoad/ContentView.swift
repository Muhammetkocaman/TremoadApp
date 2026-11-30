//
//  ContentView.swift
//  Tremoad
//
//  Created by Muhammet emin Kocaman on 27.11.2026.
//

import SwiftUI



struct ContentView: View {

    @State private var state : LoadingState = .loading
    var body: some View {
        Group{
            switch state {
            case .loading:
                ProgressView()
            case .loaded(let earthquakes):
                List(earthquakes){ earthquake in
                    HStack{
                        Text(earthquake.magnitude, format: .number.precision(.fractionLength(1)))
                        Text(earthquake.place)

                    }
                    .listStyle(.plain)

                }
            case .failed(let message):
                Text(message)
            }
        }


                .task {
                    let provider = USGSProvider()
                    do{
                       let earthquakes = try await provider.fetchEarthquakes().filter{$0.magnitude >= 3}
                        state = .loaded(earthquakes)
                    }catch{
                        print("Failed to fetch earthquakes : \(error)")
                        state = .failed("Earthquakes could not be loaded.")
                    }
                }
        }
    }



enum LoadingState {
    case loading
    case loaded([Earthquake])
    case failed(String)
}

#Preview {
    ContentView()
}
