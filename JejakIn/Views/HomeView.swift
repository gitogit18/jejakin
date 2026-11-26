//
//  HomeView.swift
//  JejakIn
//
//  Created by Anggito Sulistyo on 25/11/26.
//



import SwiftUI

struct HomeView: View {

    @StateObject private var viewModel = DestinationViewModel()

    @State private var searchText = ""
    @State private var selectedCategory = "All"

    private let categories = [
        "All", "Nature", "Beach", "Culture"
    ]

    private let primaryGreen = Color(
        red: 0.12,
        green: 0.30,
        blue: 0.25
    )

    private let backgroundColor = Color(
        red: 0.96,
        green: 0.96,
        blue: 0.94
    )

    private var filteredDestinations: [Destination] {

        viewModel.destinations.filter { destination in

            let matchesCategory =
                selectedCategory == "All" ||
                destination.category == selectedCategory

            let matchesSearch =
                searchText.isEmpty ||
                destination.name.localizedCaseInsensitiveContains(searchText) ||
                destination.location.localizedCaseInsensitiveContains(searchText)

            return matchesCategory && matchesSearch
        }
    }

    var body: some View {

        NavigationStack {

            ScrollView(showsIndicators: false) {

                VStack(alignment: .leading, spacing: 26) {

                    // MARK: Header

                    headerSection

                    // MARK: Hero

                    heroSection

                    // MARK: Search

                    searchSection

                    // MARK: Categories

                    categorySection

                    // MARK: Destinations

                    destinationSection
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 30)
            }
            .background(backgroundColor.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            
            .task {
                await viewModel.fetchDestinations()
            }
        }
        .tint(primaryGreen)
    }

    // MARK: Header Section

    private var headerSection: some View {

        HStack(alignment: .center) {

            VStack(alignment: .leading, spacing: 5) {

                Text("JejakIn.")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(primaryGreen)

                Text("Discover the beauty of Indonesia.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "location.circle.fill")
                .font(.system(size: 38))
                .foregroundColor(primaryGreen)
        }
    }

    // MARK: Hero Section

    private var heroSection: some View {

        ZStack(alignment: .bottomLeading) {

            Image("hero_indonesia")
                .resizable()
                .scaledToFill()
                .frame(height: 220)
                .frame(maxWidth: .infinity)
                .clipped()

            LinearGradient(
                colors: [
                    .clear,
                    .black.opacity(0.75)
                ],
                startPoint: .center,
                endPoint: .bottom
            )

            VStack(alignment: .leading, spacing: 8) {

                Text("EXPLORE INDONESIA")
                    .font(.caption)
                    .fontWeight(.bold)
                    .tracking(2)

                Text("Your next journey\nstarts here.")
                    .font(.system(size: 27, weight: .bold))
                    .lineSpacing(3)
            }
            .foregroundColor(.white)
            .padding(20)
        }
        .frame(height: 220)
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }

    // MARK: Search Section

    private var searchSection: some View {

        HStack(spacing: 12) {

            Image(systemName: "magnifyingglass")
                .foregroundColor(primaryGreen)
                .font(.system(size: 18))

            TextField(
                "Search destinations...",
                text: $searchText
            )
            .font(.subheadline)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
        }
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    // MARK: Category Section

    private var categorySection: some View {

        VStack(alignment: .leading, spacing: 14) {

            Text("Explore by Category")
                .font(.title3)
                .fontWeight(.bold)

            ScrollView(.horizontal, showsIndicators: false) {

                HStack(spacing: 10) {

                    ForEach(categories, id: \.self) { category in

                        Button {

                            selectedCategory = category

                        } label: {

                            Text(category)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 11)
                                .background(
                                    selectedCategory == category
                                    ? primaryGreen
                                    : Color.white
                                )
                                .foregroundColor(
                                    selectedCategory == category
                                    ? .white
                                    : primaryGreen
                                )
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    // MARK: Destination Section
    
    
    private var destinationSection: some View {
        VStack(alignment: .leading, spacing: 16) {

            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Popular Destinations")
                        .font(.title3)
                        .fontWeight(.bold)

                    Text("Discover amazing places to visit")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()

                Text("\(filteredDestinations.count) places")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(primaryGreen)
            }

            if viewModel.isLoading && viewModel.destinations.isEmpty {
                VStack(spacing: 12) {
                    ProgressView()
                        .tint(primaryGreen)

                    Text("Discovering destinations...")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 40)

            } else if let error = viewModel.errorMessage,
                      viewModel.destinations.isEmpty {

                VStack(spacing: 12) {
                    Image(systemName: "wifi.exclamationmark")
                        .font(.largeTitle)
                        .foregroundColor(.secondary)

                    Text("Unable to Load Destinations")
                        .font(.headline)

                    Text(error)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)

                    Button {
                        print("Retry button tapped")
                        
                        Task {
                            await viewModel.fetchDestinations()
                        }
                    } label: {
                        Label("Try Again", systemImage: "arrow.clockwise")
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .background(primaryGreen)
                            .clipShape(Capsule())
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 30)

            } else if filteredDestinations.isEmpty {

                ContentUnavailableView.search(text: searchText)

            } else {

                LazyVStack(spacing: 14) {
                    ForEach(filteredDestinations) { destination in
                        DestinationCard(destination: destination)
                    }
                }
            }
        }
    }
   
}
