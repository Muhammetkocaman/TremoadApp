import SwiftUI
import MapKit
struct EarthquakeMapView : View {
    let viewModel : EarthquakeViewModel

    var body: some View{
        Map {
            if case .loaded(let earthquakes) = viewModel.state {
                ForEach(earthquakes) { earthquake in
                    Marker(earthquake.place, coordinate:earthquake.coordinate )
                        .tint(earthquake.severity.color)
                }
            }
        }
    }
}

#Preview {
    EarthquakeMapView(viewModel: EarthquakeViewModel())
}
