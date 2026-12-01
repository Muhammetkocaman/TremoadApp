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
      EarthquakeListView(viewModel: viewModel)
            .task {
            await  viewModel.loadEarthquakes()
        }

 

    }

  

  
}


#Preview {
    ContentView()
}
