//
//  CreateOutfitViewModel.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 3/22/26.
//

import Foundation
import Combine

@MainActor
class CreateOutfitViewModel: ObservableObject {

    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = OutfitService()

    // todo - use this in a view, such as a button, to create an outfit 
    func createOutfit(request: CreateOutfitRequest) async -> Outfit? {
        isLoading = true
        errorMessage = nil

        do {
            let outfit = try await service.createOutfit(request)
            isLoading = false
            return outfit
        } catch {
            print("Create outfit failed:", error)
            errorMessage = "Failed to create outfit"
            isLoading = false
            return nil
        }
    }
}
