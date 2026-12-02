import SwiftUI

struct EarthquakeListView: View {
    @Bindable var  viewModel: EarthquakeViewModel

    var body: some View {
        NavigationStack{
            Group{
                switch viewModel.state {
                case .loading:
                    ProgressView()
                    
                case .loaded(let earthquakes):
                    VStack{
                        Picker("Magnitude", selection: $viewModel.filter){
                            ForEach(MagnitudeFilter.allCases,id : \.self) { filter in
                                Text(filter.title)
                                    .tag(filter)
                            }
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal)

                    }


                    List(viewModel.filteredEarthquakes){ earthquake in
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
