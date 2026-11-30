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
                        Text(
                            earthquake.magnitude,
                            format: .number.precision(.fractionLength(1))
                        )
                        .foregroundStyle(color(for: earthquake.severity))
                        VStack(alignment: .leading){
                            Text(earthquake.place)
                            Text(earthquake.date, format: .relative(presentation: .named))

                                .font(.caption)
                                .foregroundStyle(.secondary)

                        }

                    }

                }
                .listStyle(.plain)
                .refreshable {
                    await loadEarthquakes()
                }

            case .failed(let message):
                Text(message)
            }
        }
        .task {
            await loadEarthquakes()
        }



    }

    private func color(for severity: Severity) -> Color{
        switch severity {
        case .minor:
            return .green
        case .moderate:
            return .yellow
        case .strong:
            return .orange
        case .major:
            return .red
        }
    }

    private func loadEarthquakes() async {

        let provider = USGSProvider()
        do{
            let earthquakes = try await provider.fetchEarthquakes().filter{
                $0.magnitude >= 3
            }
            state = .loaded(earthquakes)
        }catch{
            print("Failed to fetch earthquakes : \(error)")
            state = .failed("Earthquakes could not be loaded.")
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
