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
        let top: ClothingItem?
        let bottom: ClothingItem?
        let shoe: ClothingItem?
        let outerwear: ClothingItem?
        let accessories: [ClothingItem]?
    }

    struct Activity: Codable {
        let activityCategory: ActivityCategory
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
}

/* {
 "_id": "outfit_789",
 "userId": "user_123",

 "clothing": {
   "top": "item_111",
   "bottom": "item_222",
   "shoe": "item_333",
   "outerwear": "item_444",
   "accessories": ["item_555", "item_666"]
 },

 "activity": {
   "type": "run",
   "distanceMiles": 8.5,
   "durationMinutes": 72
 },

 "dateWorn": "2025-01-20",
 "timeOfDay": "morning",

 "location": {
   "name": "Boston, MA",
   "coordinates": {
     "lat": 42.3601,
     "lng": -71.0589
   }
 },

 "weather": {
   "temperatureF": 34,
   "condition": "snow",
   "windMph": 12,
   "humidity": 68,
   "source": "open-meteo"
 },

 "rating": {
   "stars": 4,
   "thermal": "too_cold",
   "notes": "Hands froze, should’ve worn gloves"
 },

 "photoUrl": "https://...",

 "createdAt": "2025-01-20T15:00:00Z"
}
*/
