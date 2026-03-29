//
//  CreateClothingItemRequest.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 3/22/26.
//

import Foundation

struct CreateClothingItemRequest: Codable {

    enum Category: String, Codable {
        case top, bottom, shoe, outerwear, accessory
    }

    let category: Category
    let brand: String?
    let model: String?
    let imageUrl: String?
    let tags: [String]?
}
