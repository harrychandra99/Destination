//
//  DestinationsViewModel.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//

import Foundation
import Combine

enum ViewState {
    case loading
    case success(cities: [DestinationEntity])
    case error(message: String)
}

@MainActor
class DestinationsViewModel: ObservableObject {
    @Published var state: ViewState = .loading
    @Published var searchText = ""
    @Published var filteredDestinations: [DestinationEntity] = []
    
    private var allDestinations: [DestinationEntity] = []
    private var cancellables = Set<AnyCancellable>()
    
    private let apiService: DestinationServiceProtocol
    
    init(apiService: DestinationServiceProtocol? = nil) {
        self.apiService = apiService ?? DestinationAPIService.shared
        
        $searchText
            .receive(on: RunLoop.main)
            .sink { [weak self] text in
                guard let self = self else { return }
                
                guard !text.isEmpty else {
                    self.filteredDestinations = self.filteredDestinations
                    return
                }
                
                self.filteredDestinations = self.allDestinations.filter { destination in
                    destination.country.localizedStandardContains(text)
                }
            }
            .store(in: &cancellables)
    }
    
    func loadDestinations() async {
        self.state = .loading
        
        do {
            let dtos = try await apiService.fetchDestinations()
            let entities = dtos.map { dto in
                DestinationMapper.mapResponseToEntity(dto: dto)
            }
            self.allDestinations = entities
            
            self.filteredDestinations = entities
            
            self.state = .success(cities: entities)
            
        } catch DecodingError.keyNotFound(let key, let context) {
            let errorMessage = "Key '\(key.stringValue)' tidak ditemukan di JSON! Jalur: \(context.codingPath)"
            self.state = .error(message: errorMessage)
            
        } catch {
            self.state = .error(message: error.localizedDescription)
        }
    }
}
