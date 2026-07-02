//
//  CityAPIService.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//

import Foundation

protocol DestinationServiceProtocol {
    func fetchDestinations() async throws -> [DestinationDTO]
}

struct DestinationAPIService: DestinationServiceProtocol {
    static let shared = DestinationAPIService()
    private init() {}
    
    private let baseURL = "https://www.hackingwithswift.com/samples/journeys/destinations.json"
    
    func fetchDestinations() async throws -> [DestinationDTO] {
        let dtos: [DestinationDTO] = try await NetworkManager.shared.fetchData(from: baseURL)
        return dtos
    }
}
