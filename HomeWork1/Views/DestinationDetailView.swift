//
//  DestinationDetailView.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//

import SwiftUI

struct DestinationDetailView: View {
    
    let destination: DestinationEntity
    
    var body: some View {
        
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                
                GeometryReader { geometry in
                    destinationImage(width: geometry.size.width)
                }
                .frame(height: 250)
                
                VStack(alignment: .leading, spacing: 16) {
                    headerTitleInfo
                    
                    photographerBadge
                    Divider()
                    
                    descriptionSection
                    Divider()
                    
                    locationSection
                    Divider()
                    
                    infoBadges
                }
                .padding(.all, 16)
            }
        }
        .navigationTitle(destination.country)
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemBackground))
    }
}


extension DestinationDetailView {
    
    private func destinationImage(width: CGFloat) -> some View {

        ZStack(alignment: .bottomTrailing){
            loadImageRemote(from: destination.imageURL, width: width, height: 250, cornerRadius: 4)
            
            Text("\(destination.photographer)")
                .padding(10)
                .font(.largeTitle)
                .background(.ultraThinMaterial)
                .offset(x: -8, y:-8)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        
    }
    
    private var headerTitleInfo: some View {
        HStack {
            Text(destination.country)
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Spacer()
            
            loadImageRemote(from: destination.flagURL, width: 40, height: 26, cornerRadius: 4, fallbackIcon: "flag.fill")
                .shadow(radius: 20, x: 10, y: 10)
        }
    }
    
    private var photographerBadge: some View {
        Label("Captured by \(destination.photographer)", systemImage: "camera")
            .font(.subheadline)
            .foregroundColor(.secondary)
    }
    
    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("About")
                .font(.title3)
                .fontWeight(.bold)
            
            Text(destination.description)
                .font(.body)
                .foregroundColor(.primary)
                .lineSpacing(6)
        }
    }
    
    private var locationSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Location Coordinates", systemImage: "mappin.and.ellipse")
                .font(.headline)
                .foregroundColor(.primary)
            
            HStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Latitude")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(String(format: "%.4f", destination.coordinate.lat))
                        .font(.body)
                        .fontWeight(.medium)
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Longitude")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(String(format: "%.4f", destination.coordinate.lon))
                        .font(.body)
                        .fontWeight(.medium)
                }
            }
            .padding(12)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
    
    private var infoBadges: some View {
        HStack(spacing: 16) {
            
            InfoBadgeView(
                emoji: "👥",
                title: "Population",
                value: "\(destination.population) jiwa"
            )
            
            InfoBadgeView(
                emoji: "💰",
                title: "Price Level",
                value: "Level \(destination.price)"
            )
        }
    }
}

#Preview {
    let sampleDestination = DestinationEntity(
        id: "dest_tokyo_2026",
        country: "Japan",
        photographer: "Takeshi Sato",
        price: 4,
        population: 14000000,
        coordinate: Coordinate(lat: 35.6764, lon: 139.6500),
        description: "Tokyo is Japan’s bustling capital, mixing ultra-modern skyscrapers with historic Shinto shrines. Known for its incredible food scene, neonlit streets, and efficient public transit.",
        imageURL: URL(string: "https://unsplash.com"),
        flagURL: URL(string: "https://flagcdn.com"),
        priceColorName: "red"
    )
    
    DestinationDetailView(destination: sampleDestination)
}
