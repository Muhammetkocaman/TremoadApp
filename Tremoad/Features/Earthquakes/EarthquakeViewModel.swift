import SwiftUI

@Observable
class EarthquakeViewModel {
    private(set) var state: LoadingState = .loading
    var filter : MagnitudeFilter = .all
    var sortOrder : SortOrder = .newest

    var filteredEarthquakes : [Earthquake]{
        guard case .loaded(let earthquakes) = state else {
            return []
        }
        return earthquakes.filter{$0.magnitude >= filter.minimum}
    }

    func loadEarthquakes() async {

        let provider = USGSProvider()
        do{
            let earthquakes = try await provider.fetchEarthquakes()
            state = .loaded(earthquakes)
        }catch{
            print("Failed to fetch earthquakes : \(error)")
            state = .failed("Earthquakes could not be loaded.")
        }

    }


    func sortedEarthquakes(userLocation : CLLocation?)-> [Earthquake] {
        switch sortOrder {
        case .newest:
            return filteredEarthquakes
            
        case .nearest:
            guard let userLocation  else { return filteredEarthquakes }

            return filteredEarthquakes
                .sorted{
                    $0
                        .distance(from: userLocation) < $1.distance(
                            from: userLocation
                        )
                }
        }
    }
}






enum LoadingState {
    case loading
    case loaded([Earthquake])
    case failed(String)
}
