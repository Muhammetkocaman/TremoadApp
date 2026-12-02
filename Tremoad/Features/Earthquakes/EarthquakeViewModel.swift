import SwiftUI

@Observable
class EarthquakeViewModel {
    private(set) var state: LoadingState = .loading

    func loadEarthquakes() async {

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
