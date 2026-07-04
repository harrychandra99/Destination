//
//  DestinationMapper.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//

import Foundation

struct DestinationMapper{
    static func mapResponseToEntity(dto: DestinationDTO) -> DestinationEntity {
        
        let levelPriceColorName = Constant.PriceLevelColor.determine(from: dto.price).rawValue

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
            priceColorName: levelPriceColorName
        )
    }
}
