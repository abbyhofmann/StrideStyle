//
//  ClothingItem.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 3/22/26.
//

import Foundation

struct ClothingItem: Codable, Identifiable {
    let id: String
    let userId: String
    let category: ClothingCategory
    let brand: String?
    let model: String?
    let imageUrl: String?
    let tags: [String]?

    let createdAt: Date?
    let updatedAt: Date?
    
    enum ClothingCategory: String, Codable {
        case top, bottom, shoe, outerwear, accessory
    }

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userId
        case category
        case brand
        case model
        case imageUrl
        case tags
        case createdAt
        case updatedAt
    }
    
    var clothingItemIcon: String {
        switch category {
        case .top:  return "tshirt"
        case .bottom:  return "trousers"
        case .shoe: return "shoe"
        case .outerwear:   return "jacket"
        case .accessory:  return "hat.cap"
        default:        return "hanger"
        }
    }
}
