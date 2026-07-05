//
//  View.swift
//  HomeWork1
//
//  Created by Kalvin on 01/07/26.
//

import SwiftUI

extension View {
    
    func loadImageRemote (
        from url: URL?,
        width: CGFloat? = nil,
        height: CGFloat,
        cornerRadius: CGFloat,
        fallbackIcon: String = "photo"
    ) -> some View {
        AsyncImage(url: url){ phase in
            switch phase {
            case .empty:
                ProgressView()
                
            case .success(let image):
                image.resizable()
                    .scaledToFill()
                    .frame(width: width, height: height)
                    .clipped()
                
            case .failure:
                ZStack {
                    Color.gray.opacity(0.2)
                    Image(systemName: fallbackIcon)
                        .foregroundColor(.gray)
                }
                
            @unknown default:
                ProgressView()
            }
        }
        .frame(width: width, height: height)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
    
}
