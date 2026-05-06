//
//  CreateOutfitRequest.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 3/22/26.
//

import Foundation

struct CreateOutfitRequest: Codable {

    struct Clothing: Codable {
        let tops: [String]
        let bottoms: [String]
        let shoes: [String]
        let outerwear: [String]
        let accessories: [String]
    }

    struct Activity: Codable {
        let type: String
        let distanceMiles: Double?
        let durationMinutes: Double?
        let effort: String?
        let descriptiveTitle: String
    }

    struct Location: Codable {
        let name: String?
        let coordinates: Coordinates?

        struct Coordinates: Codable {
            let type: String  // "Point"
            let coordinates: [Double] // [longitude, latitude]
        }
    }

    struct Rating: Codable {
        let stars: Int?
        let temperatureComfort: String?
        let comment: String?
    }

    let clothing: Clothing
    let activity: Activity
    let dateWorn: Date
    let location: Location?
    let rating: Rating?
    let photoUrl: String?
}
