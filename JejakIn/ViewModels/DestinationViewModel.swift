//
//  DestinationViewModel.swift
//  JejakIn
//
//  Created by Anggito Sulistyo on 25/11/26.
//

import Foundation

@MainActor
final class DestinationViewModel: ObservableObject {

    @Published var destinations: [Destination] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let apiService = TourismAPIService()

    func fetchDestinations() async {

        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            destinations = try await apiService.fetchDestinations()
        } catch {
            errorMessage = "Failed to load destinations. Please try again."
            print("API Error: \(error.localizedDescription)")
        }
    }
}
