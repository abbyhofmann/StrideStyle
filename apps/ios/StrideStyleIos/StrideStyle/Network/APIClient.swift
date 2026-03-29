//
//  APIClient.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 1/10/26.
//


import Foundation
import FirebaseAuth

class APIClient {
    static let shared = APIClient()

    private let baseURL = "http://localhost:4000"

    func apiRequest(
        path: String,
        method: String = "GET",
        body: Data? = nil
    ) async throws -> Data {

        guard let user = Auth.auth().currentUser else {
            throw URLError(.userAuthenticationRequired)
        }

        let token = try await user.getIDToken()
        print(token) // todo - remove 

        guard let url = URL(string: "\(baseURL)\(path)") else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = method
        request.httpBody = body

        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let (data, response) = try await URLSession.shared.data(for: request)

        // Optional: check status code
        if let httpResponse = response as? HTTPURLResponse,
           !(200...299).contains(httpResponse.statusCode) {
            throw URLError(.badServerResponse)
        }

        return data
    }
}
