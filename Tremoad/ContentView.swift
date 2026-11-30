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
                print("DEPREM SAYISI \(earthquakes.count)")
            }catch{
                print("hata var \(error)")
            }
        }
    }
}

#Preview {
    ContentView()
}
