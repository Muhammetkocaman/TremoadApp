//
//  ContentView.swift
//  Tremoad
//
//  Created by Muhammet emin Kocaman on 27.11.2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .task {
            let provider = USGSProvider()
            do{
                let earthquakes = try await provider.fetchEarthquakes()
                print("Earthquake count: \(earthquakes.count)")
            }catch{
                print("UFailed to fetch earthquakes : \(error)")
            }
        }
    }
}

#Preview {
    ContentView()
}
