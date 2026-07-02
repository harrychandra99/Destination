//
//  CityDTO.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//

import Foundation

struct DestinationDTO: Decodable, Identifiable {
    let id: String
    let country: String
    let photographer: String
    let price: Int
    let population: Int
    let latitude: Double
    let longitude: Double
    let description: String
    
    let imageURL: String
    let flagURL: String
    
    enum CodingKeys: String, CodingKey {
        case id, country, photographer, price, population, latitude, longitude, description
        case imageURL = "imageURL"
        case flagURL = "flagURL"
    }
}


