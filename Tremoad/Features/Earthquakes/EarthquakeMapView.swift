import SwiftUI
import MapKit
struct EarthquakeMapView : View {
    let locationManager : LocationManager
    let viewModel : EarthquakeViewModel
    @State private var selectedEarthquake : Earthquake?
    var body: some View{
        Map(selection :$selectedEarthquake) {
                ForEach(viewModel.filteredEarthquakes) { earthquake in
                    Marker(earthquake.place, coordinate:earthquake.coordinate )
                        .tint(earthquake.severity.color)
                        .tag(earthquake)
                }
            UserAnnotation()


        }
        .mapControls{
            MapUserLocationButton()
        }
        .sheet(item: $selectedEarthquake){ earthquake in EarthquakeDetailView(earthquake: earthquake, userLocation: locationManager.userLocation)
        }
    }
}

#Preview {
}
