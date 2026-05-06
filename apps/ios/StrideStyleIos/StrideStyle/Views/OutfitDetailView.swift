//
//  OutfitDetailView.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 5/3/26.
//


import SwiftUI

struct OutfitDetailView: View {
    let outfit: Outfit

    var body: some View {
        VStack(spacing: 20) {

            Text("Outfit Details")
                .font(.title)

            Text("Activity: \(outfit.activity?.type.rawValue ?? "Unknown")")

            if let distance = outfit.activity?.distanceMiles {
                Text("Distance: \(distance, specifier: "%.1f") miles")
            }

            RatingView(rating: outfit.rating?.stars ?? 0)
            
            ForEach(outfit.clothing ?? [], id: \.self) { item in
                ClothingItemView(clothingItem: item)
            }
            

            Spacer()
        }
        .padding()
    }
}
