import SwiftUI

struct EarthquakeDetailView : View {
    let earthquake : Earthquake
    var body: some View {
        VStack(alignment : .center){
            Text("\(earthquake.magnitude, format : .number.precision(.fractionLength(1)))")
                .font(.largeTitle)
                .foregroundStyle(earthquake.severity.color)
            Text("\(earthquake.place)")
                .font(.subheadline)
            Text(earthquake.date, format: .dateTime)
            Text("\(earthquake.depthKm, format : .number.precision(.fractionLength(1))) km")


        }
    }
}

#Preview {
    EarthquakeDetailView(earthquake: Earthquake(id: "23432", place: "malatya", magnitude: 23, latitude: 4, longitude: 5, depthKm: 5, date: .now))
}
