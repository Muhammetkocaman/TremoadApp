//
//  ContentView.swift
//  Tremoad
//
//  Created by Muhammet emin Kocaman on 27.11.2026.
//

import SwiftUI



struct ContentView: View {

    @State private var viewModel = EarthquakeViewModel()
    @State private var locationManager = LocationManager()

    var body: some View {
        TabView{
            EarthquakeListView(viewModel: viewModel, locationManager: locationManager)
                .tabItem{
                    Label("List",systemImage : "list.bullet")
                }
            EarthquakeMapView(locationManager: LocationManager(), viewModel: viewModel)
                .tabItem{
                    Label("Map",systemImage : "map")
                }
        }
        .task {
            await  viewModel.loadEarthquakes()
            locationManager.requestPermission()
        }

 

    }

  

  
}


#Preview {
    ContentView()
}
