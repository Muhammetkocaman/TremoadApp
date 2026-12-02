import SwiftUI

struct EarthquakeListView: View {
    let viewModel: EarthquakeViewModel

    var body: some View {
        NavigationStack{
            Group{
                switch viewModel.state {
                case .loading:
                    ProgressView()
                case .loaded(let earthquakes):
                    List(earthquakes){ earthquake in
                        NavigationLink{
                            EarthquakeDetailView(earthquake: earthquake)

                        }label:{
                                HStack{
                                    Text(
                                        earthquake.magnitude,
                                        format: .number.precision(.fractionLength(1))
                                    )
                                    .foregroundStyle(earthquake.severity.color)
                                    VStack(alignment: .leading){
                                        Text(earthquake.place)
                                        Text(earthquake.date, format: .relative(presentation: .named))

                                            .font(.caption)
                                            .foregroundStyle(.secondary)

                                    }

                                }
                            }
                        }
                    .listStyle(.plain)
                    .refreshable {
                        await viewModel.loadEarthquakes()
                    }

                case .failed(let message):
                    Text(message)
                }
                    }

            .navigationTitle("Earthquakes")

            }
        }
    }



#Preview {
    EarthquakeListView(viewModel: EarthquakeViewModel())
}
