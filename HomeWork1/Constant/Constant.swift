//
//  Constant.swift
//  HomeWork1
//
//  Created by Kalvin on 04/07/26.
//

import SwiftUI

enum Constant {
    
    enum PriceLevelColor: String {
        case low = "green"
        case medium = "orange"
        case high = "red"
        
        var color: Color {
            switch self {
            case .low:
                return .green
            case .medium:
                return .orange
            case .high:
                return .red
            }
        }
        
        static func determine(from price: Int) -> PriceLevelColor {
            if price <= 1 {
                return .low
            } else if price == 2 {
                return .medium
            } else {
                return .high
            }
        }
    }
    
}
