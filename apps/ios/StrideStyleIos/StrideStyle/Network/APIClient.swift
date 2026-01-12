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

    func apiRequest(path: String, method: String = "GET", body: Data? = nil, completion: @escaping (Data?) -> Void) {
        guard let user = Auth.auth().currentUser else { return }

        user.getIDToken { token, error in
            guard let token = token else { return }

            let url = URL(string: "http://localhost:4000\(path)")!
            var request = URLRequest(url: url)
            request.httpMethod = method
            request.httpBody = body
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")

            URLSession.shared.dataTask(with: request) { data, _, _ in
                completion(data)
            }.resume()
        }
    }
}
