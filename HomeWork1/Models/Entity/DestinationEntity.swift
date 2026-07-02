//
//  CityEntity.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//

import Foundation

struct DestinationEntity: Identifiable, Hashable {
    let id: String
    let country: String
    let photographer: String
    let price: Int
    let population: Int
    let coordinate: Coordinate
    let description: String
    let imageURL: URL?
    let flagURL: URL?
    
    let priceColorName: String
}

struct Coordinate: Hashable {
    let lat: Double
    let lon: Double
}
