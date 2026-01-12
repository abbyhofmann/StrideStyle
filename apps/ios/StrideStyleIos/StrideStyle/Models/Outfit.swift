//
//  Outfit.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 1/10/26.
//


struct Outfit: Codable, Identifiable {
    var id: String
    var top: String
    var bottom: String
    var shoes: String
    var date: String
    var activityType: String
    var rating: Int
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
