//
//  ContentView.swift
//  Tremoad
//
//  Created by Muhammet emin Kocaman on 27.11.2026.
//

import SwiftUI



struct ContentView: View {

    @State private var viewModel = EarthquakeViewModel()

    var body: some View {
        Group{
            switch viewModel.state {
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
                    await viewModel.loadEarthquakes()
                }

            case .failed(let message):
                Text(message)
            }
        }
        .task {
            await  viewModel.loadEarthquakes()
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

  
}


#Preview {
    ContentView()
}
