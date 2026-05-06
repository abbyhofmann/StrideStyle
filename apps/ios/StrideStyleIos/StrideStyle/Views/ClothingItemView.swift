//
//  ClothingItemView.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 5/5/26.
//
import SwiftUI

struct ClothingItemView: View {
    let clothingItem: ClothingItem

    var body: some View {
        HStack(spacing: 2) {
            Image(systemName: clothingItem.clothingItemIcon)
                .font(.title2)
                .foregroundColor(.gray.opacity(0.6))
                .frame(width: 30)
            VStack(spacing: 2) {
                Text("\(clothingItem.brand ?? "Unknown Brand")")
                Text("\(clothingItem.model ?? "Unknown Model")")
            }
        }
    }
}
