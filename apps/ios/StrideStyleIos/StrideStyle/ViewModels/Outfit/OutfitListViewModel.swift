import Foundation
import Combine

@MainActor
class OutfitListViewModel: ObservableObject {

    @Published var outfits: [Outfit] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = OutfitService()

    func loadOutfits() async {
        isLoading = true
        errorMessage = nil

        do {
            outfits = try await service.fetchMyOutfits()
        } catch {
            print("Failed to load outfits:", error)
            errorMessage = "Failed to load outfits"
        }

        isLoading = false
    }
}
