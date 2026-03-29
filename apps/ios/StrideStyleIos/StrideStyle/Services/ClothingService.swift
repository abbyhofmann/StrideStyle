//
//  ClothingService.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 3/22/26.
//

import Foundation

class ClothingService {

    func fetchMyClothing() async throws -> [ClothingItem] {

        let data = try await APIClient.shared.apiRequest(path: "/clothing/me")

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        return try decoder.decode([ClothingItem].self, from: data)
    }
    
    func createClothingItem(_ clothingItem: CreateClothingItemRequest) async throws -> ClothingItem {

            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601

            let body = try encoder.encode(clothingItem)

            let data = try await APIClient.shared.apiRequest(
                path: "/clothing",
                method: "POST",
                body: body
            )

            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601

            return try decoder.decode(ClothingItem.self, from: data)
        }
}
