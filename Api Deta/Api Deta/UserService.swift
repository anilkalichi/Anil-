//
//  UserService.swift
//  Api Deta
//
//  Created by ANIL KALICHAPPIDI on 26/01/26.
//

import Foundation

enum APIError: Error, LocalizedError {
    case invalidURL
    case requestFailed(underlying: Error)
    case invalidResponse
    case httpError(statusCode: Int)
    case decodingFailed(underlying: Error)
    case emptyResponse

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL."
        case .requestFailed(let underlying):
            return "Network request failed: \(underlying.localizedDescription)"
        case .invalidResponse:
            return "Invalid response from server."
        case .httpError(let statusCode):
            return "HTTP error with status code \(statusCode)."
        case .decodingFailed:
            return "Failed to decode server response."
        case .emptyResponse:
            return "No data found."
        }
    }
}

protocol UserServicing {
    func fetchUsers(completion: @escaping (Result<[User], APIError>) -> Void)
}

final class UserService: UserServicing {
    private let session: URLSession
    private let baseURL = URL(string: "https://jsonplaceholder.typicode.com")!

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchUsers(completion: @escaping (Result<[User], APIError>) -> Void) {
        let endpoint = baseURL.appendingPathComponent("users")
        var request = URLRequest(url: endpoint)
        request.httpMethod = "GET"

        let task = session.dataTask(with: request) { data, response, error in
            // Network error
            if let error = error {
                DispatchQueue.main.async { completion(.failure(.requestFailed(underlying: error))) }
                return
            }

            // Response validation
            guard let http = response as? HTTPURLResponse else {
                DispatchQueue.main.async { completion(.failure(.invalidResponse)) }
                return
            }

            guard 200..<300 ~= http.statusCode else {
                DispatchQueue.main.async { completion(.failure(.httpError(statusCode: http.statusCode))) }
                return
            }

            // Data presence
            guard let data = data, !data.isEmpty else {
                DispatchQueue.main.async { completion(.failure(.emptyResponse)) }
                return
            }

            // Decode
            do {
                let users = try JSONDecoder().decode([User].self, from: data)
                DispatchQueue.main.async { completion(.success(users)) }
            } catch {
                DispatchQueue.main.async { completion(.failure(.decodingFailed(underlying: error))) }
            }
        }

        task.resume()
    }
}
