//
//  DestinationMapper.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//

import Foundation

struct DestinationMapper{
    static func mapResponseToEntity(dto: DestinationDTO) -> DestinationEntity {
        let colorName: String
        
        if dto.price <= 1 {
            colorName = "green"
        } else if dto.price == 2 {
            colorName = "orange"
        } else {
            colorName = "red"
        }
        
        return DestinationEntity(
            id: dto.id,
            country: dto.country,
            photographer: dto.photographer,
            price: dto.price,
            population: dto.population,
            coordinate: Coordinate(lat: dto.latitude, lon: dto.longitude),
            description: dto.description,
            imageURL: URL(string: dto.imageURL),
            flagURL: URL(string: dto.flagURL),
            priceColorName: colorName
        )
    }
}
