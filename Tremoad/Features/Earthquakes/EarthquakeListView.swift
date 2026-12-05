import SwiftUI
import CoreLocation

struct EarthquakeListView: View {
    @Bindable var  viewModel: EarthquakeViewModel
    let locationManager : LocationManager

    var body: some View {
        NavigationStack{
            Group{
                switch viewModel.state {
                case .loading:
                    ProgressView()

                case .loaded:
                    VStack{
                        Picker("Magnitude", selection: $viewModel.filter){
                            ForEach(MagnitudeFilter.allCases,id : \.self) { filter in
                                Text(filter.title)
                                    .tag(filter)
                            }
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal)

                        Picker("Sort", selection: $viewModel.sortOrder){
                            ForEach(SortOrder.allCases,id : \.self) { order in
                                Text(order.title)
                                    .tag(order)
                            }
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal)

                        if locationManager.authorizationStatus == .denied {
                            Text("Location is off. Enable it in Settings to see distances.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }


                    if viewModel.filteredEarthquakes.isEmpty {
                        ContentUnavailableView(
                            "No Earthquakes",
                            systemImage: "checkmark.circle",
                            description: Text("Try a lower magnitude filter.")
                        )
                    }else {
                        List(viewModel.sortedEarthquakes(userLocation: locationManager.userLocation)){ earthquake in
                            NavigationLink{
                                EarthquakeDetailView(earthquake: earthquake, userLocation: locationManager.userLocation )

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
                                    Spacer()
                                    if let userLocation = locationManager.userLocation {
                                        Text("\(earthquake.distance(from: userLocation), format: .number.precision(.fractionLength(0))) km")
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
                    }

                }

                case .failed(let message):
                    Text(message)
                }
                    }

            .navigationTitle("Earthquakes")

            }
        }
    }


