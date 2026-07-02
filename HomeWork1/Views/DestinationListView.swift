//
//  DestinationListView.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//

import SwiftUI

struct DestinationListView: View {
    
    @StateObject private var viewModel = DestinationsViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle:
                    Color.clear
                case .loading:
                    loadingView
                case .success(let destinations):
                    contentView(destinations: destinations)
                case .error(let message):
                    errorView(message: message)
                }
            }
            
            .navigationTitle("Destinations")
            .task {
                await viewModel.loadDestinations()
            }
            .searchable(text: $viewModel.searchText, prompt: "Search Country")
        }
    }
}

extension DestinationListView {
    private var loadingView: some View {
        ProgressView("Loading Destinations...")
    }
    
    private func contentView(destinations: [DestinationEntity]) -> some View {
        Group {
            if viewModel.filteredDestinations.isEmpty {
                Text("No Destinations Found")
                    .foregroundColor(.secondary)
            } else {
                List(viewModel.filteredDestinations) { destination in
                    
                    DestinationCardView(city: destination)
                        .background(
                            NavigationLink(value: destination) {
                                EmptyView()
                            }
                                .opacity(0)
                            
//                            NavigationLink(destination: DestinationDetailView(destination: destination)) {
//                                        EmptyView()
//                                    }
                            
                        )
                        .buttonStyle(.plain)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))

                    
                }
                .listStyle(.plain)
                .navigationDestination(for: DestinationEntity.self) { selectedDestination in
                    DestinationDetailView(destination: selectedDestination)
                }
            }
        }
    }
    
    private func errorView(message: String) -> some View {
        Text("Error: \(message)")
            .foregroundColor(.red)
            .multilineTextAlignment(.center)
            .padding()
    }
}
