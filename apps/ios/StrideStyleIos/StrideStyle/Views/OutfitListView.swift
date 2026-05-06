import SwiftUI

struct OutfitListView: View {

    @EnvironmentObject var authVM: AuthViewModel
    @StateObject private var viewModel = OutfitListViewModel()
    @State private var selectedOutfit: Outfit?

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                } else if let error = viewModel.errorMessage {
                    Text(error)
                } else {
                    // todo - update content displayed here 
                    List(viewModel.outfits) { outfit in
                        HStack(spacing: 12) {
                            
                            Image("boston-run")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 80, height: 80)
                                .clipped()
                                .cornerRadius(10)
                            
                            VStack(alignment: .leading) {
                                Text("\(outfit.formattedDate) - \(outfit.activity?.type.rawValue.capitalized ?? "Unknown activity")")
                                
                                if let distance = outfit.activity?.distanceMiles {
                                    Text("\(distance, specifier: "%.1f") miles")
                                        .font(.subheadline)
                                }
                                RatingView(rating: outfit.rating?.stars ?? 0)
                            }
                        }
                        .onTapGesture {
                            selectedOutfit = outfit
                        }
                    }
                    .sheet(item: $selectedOutfit) { outfit in
                        OutfitDetailView(outfit: outfit)
                    }
                }
            }
            .navigationTitle("My Outfits")
            .toolbar {
                Button("Logout") {
                    authVM.signOut()
                }
            }
        }
        .task {
            await viewModel.loadOutfits()
        }
    }
}
