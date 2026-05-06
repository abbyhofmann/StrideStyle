//
//  Outfit.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 1/10/26.
//


import Foundation

struct Outfit: Codable, Identifiable {
    let id: String

    struct Clothing: Codable {
        let tops: [ClothingItem]
        let bottoms: [ClothingItem]
        let shoes: [ClothingItem]
        let outerwear: [ClothingItem]
        let accessories: [ClothingItem]
    }

    struct Activity: Codable {
        let type: ActivityCategory
        let distanceMiles: Double?
        let durationMinutes: Double?
        let effort: EffortCategory?
        let descriptiveTitle: String
    }
    
    enum ActivityCategory: String, Codable {
        case run, walk, hike, ski, cycle, gym, other
    }
    
    enum EffortCategory: String, Codable {
        case easy, moderate, hard
    }
    
    struct Location: Codable {
        let name: String?

        struct Coordinates: Codable {
            let type: String
            let coordinates: [Double] // [longitude, latitude]
        }

        let coordinates: Coordinates
    }
    
    struct Weather: Codable {
        let temperatureF: Double?
        let windMph: Double?
        let conditions: String?
    }
    
    struct Rating: Codable {
        let stars: Int
        let temperatureComfort: TempComfortCategory
        let comment: String
    }
    
    enum TempComfortCategory: String, Codable {
        case too_cold, just_right, too_hot
    }

    let clothing: Clothing
    let activity: Activity?
    let dateWorn: Date?
    let location: Location?
    let weather: Weather?
    let rating: Rating?
    let photoUrl: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case clothing
        case activity
        case dateWorn
        case location
        case weather
        case rating
        case photoUrl
    }
    
    var formattedDate: String {
        guard let date = dateWorn else { return "Unknown" }
        return date.formatted(.dateTime.month(.wide).day())
    }
}

