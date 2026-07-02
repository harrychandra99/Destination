//
//  DestinationCardView.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//


import SwiftUI

struct DestinationCardView: View {
    
    let city: DestinationEntity
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            destinationImage
            
            VStack(alignment: .leading) {
                headerTitleInfo
                descriptionText
                footerBadges
            }
            .padding(16)
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: Color.black.opacity(0.1), radius: 6, x:0, y:3)
    }
}

extension DestinationCardView {
    
    private var destinationImage: some View {
        loadImageRemote(
            from: city.imageURL,
            height: 180,
            cornerRadius: 0
        )
        
    }
    
    private var headerTitleInfo: some View {
        HStack {
            Text(city.country)
                .font(.title3)
                .fontWeight(.bold)
            
            Spacer()
            
            loadImageRemote(
                from: city.flagURL,
                width: 32,
                height: 21,
                cornerRadius: 3,
                fallbackIcon: "flag.fill"
            )
            .shadow(radius: 20, x: 10, y: 10)
        }
    }
    
    private var descriptionText: some View {
        Text(city.description)
            .font(.subheadline)
            .foregroundColor(.secondary)
            .lineLimit(2)
    }
    
    private var badgeColor: Color {
        switch city.priceColorName {
        case "green": return Color.green
        case "orange": return Color.orange
        case "red": return Color.red
        default: return Color.gray
        }
    }
    
    private var footerBadges: some View {
        HStack {
            Label("Price Level: \(city.price)", systemImage: "dollarsign.circle")
                .font(.caption)
                .fontWeight(.bold)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(badgeColor.opacity(0.1))
                .foregroundColor(badgeColor)
                .clipShape(Capsule())
            
            Spacer()
            
            Text("👥 \(city.population) population")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.top, 4)
    }
}
