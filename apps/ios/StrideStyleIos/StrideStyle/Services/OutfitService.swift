//
//  OutfitService.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 3/15/26.
//

import Foundation

class OutfitService {

    func fetchMyOutfits() async throws -> [Outfit] {

        let data = try await APIClient.shared.apiRequest(path: "/outfits/me")

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        return try decoder.decode([Outfit].self, from: data)
    }
    
    func createOutfit(_ outfit: CreateOutfitRequest) async throws -> Outfit {

            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601

            let body = try encoder.encode(outfit)

            let data = try await APIClient.shared.apiRequest(
                path: "/outfits",
                method: "POST",
                body: body
            )

            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601

            return try decoder.decode(Outfit.self, from: data)
        } // what does the decoding do? what happens if the trys fail - where are the failures handled? 
}
