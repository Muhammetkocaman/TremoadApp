import SwiftUI
import MapKit

struct EarthquakeDetailView: View {
    let earthquake: Earthquake

    var body: some View {
        VStack {
            Map(initialPosition: .region(MKCoordinateRegion(
                center: earthquake.coordinate,
                span: MKCoordinateSpan(latitudeDelta: 5, longitudeDelta: 5)
            ))) {
                Marker(earthquake.place, coordinate: earthquake.coordinate)
                    .tint(earthquake.severity.color)
            }
            .frame(height: 250)

            Text(earthquake.magnitude, format: .number.precision(.fractionLength(1)))
                .font(.largeTitle)
                .foregroundStyle(earthquake.severity.color)
            Text(earthquake.place)
                .font(.subheadline)

            VStack{
                DetailRow(title: "Time", value: earthquake.date.formatted(.dateTime))
                DetailRow(title: "Depth", value:"\( earthquake.depthKm.formatted(.number.precision(.fractionLength(1))))  km")
                DetailRow(title: "Coordinates", value: "\(earthquake.latitude.formatted(.number.precision(.fractionLength(1)))) / \(earthquake.longitude.formatted(.number.precision(.fractionLength(1))))")
            }
            .padding()
            Spacer()

        }
    }
    struct DetailRow : View {
        let title : String
        let value : String

        var body : some View {
            HStack {
                Text(title)
                    .foregroundStyle(.secondary)
                Spacer()
                Text(value)
            }


        }
    }



}

#Preview {
    EarthquakeDetailView(earthquake: Earthquake(
        id: "23432",
        place: "Malatya",
        magnitude: 5.4,
        latitude: 38.35,
        longitude: 38.31,
        depthKm: 10,
        date: .now
    ))
}
