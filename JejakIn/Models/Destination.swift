//
//  Destination.swift
//  JejakIn
//
//  Created by Anggito Sulistyo on 25/11/26.
//

import Foundation

struct Destination: Identifiable, Decodable {
    let id: Int
    let name: String
    let description: String
    let address: String
    let longitude: Double
    let latitude: Double
    let like: Int
    let image: String

    // Properties used by the existing UI
    var location: String {
        address
    }

    var imageURL: String {
        image
    }

    var category: String {
        switch id {
        case 4, 7, 8, 10, 11:
            return "Beach"
        case 5:
            return "Culture"
        default:
            return "Nature"
        }
    }
}

// Root structure of the API response
struct TourismAPIResponse: Decodable {
    let error: Bool
    let message: String
    let count: Int
    let places: [Destination]
}


