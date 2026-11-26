//
//  TourismAPIServices.swift
//  JejakIn
//
//  Created by Anggito Sulistyo on 25/11/26.
//


import Foundation

struct TourismAPIService {

    private let apiURL = URL(
        string: "https://tourism-api.dicoding.dev/list"
    )!

    func fetchDestinations() async throws -> [Destination] {

        let (data, response) = try await URLSession.shared.data(
            from: apiURL
        )

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let result = try JSONDecoder().decode(
            TourismAPIResponse.self,
            from: data
        )

        guard !result.error else {
            throw URLError(.cannotParseResponse)
        }

        return result.places
    }
}

