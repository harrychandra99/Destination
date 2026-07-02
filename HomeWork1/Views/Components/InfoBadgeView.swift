//
//  InfoBadgeView.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//

import SwiftUI

struct InfoBadgeView: View {
    let emoji: String
    let title: String
    let value: String
    
    var body: some View {
        HStack(spacing: 8) {
            Text(emoji)
                .font(.title3)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(value)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .lineLimit(1) // Mencegah teks melar ke bawah jika terlalu panjang
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
