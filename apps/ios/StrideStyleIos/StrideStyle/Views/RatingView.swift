//
//  RatingView.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 5/5/26.
//
import SwiftUI

struct RatingView: View {
    let rating: Int
    let maxRating = 5

    var body: some View {
        HStack(spacing: 2) {
            ForEach(1...maxRating, id: \.self) { index in
                Image(systemName: index <= rating ? "star.fill" : "star")
                    .foregroundColor(index <= rating ? .yellow : .gray.opacity(0.3))
            }
        }
    }
}
