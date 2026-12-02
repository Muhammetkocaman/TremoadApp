import SwiftUI
import MapKit
struct EarthquakeMapView : View {
    let viewModel : EarthquakeViewModel
    @State private var selectedEarthquake : Earthquake?
    var body: some View{
        Map(selection :$selectedEarthquake) {
            if case .loaded(let earthquakes) = viewModel.state {
                ForEach(earthquakes) { earthquake in
                    Marker(earthquake.place, coordinate:earthquake.coordinate )
                        .tint(earthquake.severity.color)
                        .tag(earthquake)
                }
            }
        }
        .sheet(item: $selectedEarthquake){ earthquake in EarthquakeDetailView(earthquake: earthquake)
        }
    }
}

#Preview {
}
