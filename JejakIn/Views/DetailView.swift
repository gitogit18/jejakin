//
//  DetailView.swift
//  JejakIn
//
//  Created by Anggito Sulistyo on 25/11/26.
//

import SwiftUI

struct DetailView: View {

    let destination: Destination

    @Environment(\.dismiss) private var dismiss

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

    var body: some View {

        ScrollView(showsIndicators: false) {

            VStack(alignment: .leading, spacing: 0) {

                heroSection

                VStack(alignment: .leading, spacing: 22) {

                    destinationHeader

                    Divider()

                    descriptionSection
                }
                .padding(22)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white)

            }
            .frame(maxWidth: .infinity)
        }
        .background(backgroundColor)
        .ignoresSafeArea(edges: .top)
        .toolbar(.hidden, for: .navigationBar)
    }

    // MARK: - Hero Section

    private var heroSection: some View {

        GeometryReader { geometry in

            ZStack(alignment: .topLeading) {

                AsyncImage(
                    url: URL(string: destination.imageURL)
                ) { phase in

                    switch phase {

                    case .success(let image):

                        image
                            .resizable()
                            .scaledToFill()

                    case .failure:

                        Color.gray.opacity(0.2)
                            .overlay {
                                Image(systemName: "photo")
                                    .font(.largeTitle)
                                    .foregroundColor(.secondary)
                            }

                    case .empty:

                        Color.gray.opacity(0.15)
                            .overlay {
                                ProgressView()
                                    .tint(primaryGreen)
                            }

                    @unknown default:

                        Color.gray.opacity(0.2)
                    }
                }
                .frame(
                    width: geometry.size.width,
                    height: 320
                )
                .clipped()

                LinearGradient(
                    colors: [
                        .black.opacity(0.4),
                        .clear
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )

                Button {

                    dismiss()

                } label: {

                    Label(
                        "Back",
                        systemImage: "chevron.left"
                    )
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 11)
                    .background(.ultraThinMaterial)
                    .clipShape(Capsule())
                }
                .buttonStyle(.plain)
                .padding(.leading, 20)
                .padding(.top, 60)

            }
            .frame(
                width: geometry.size.width,
                height: 320
            )
            .clipped()
        }
        .frame(height: 320)
    }

    // MARK: - Destination Header

    private var destinationHeader: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text(destination.category.uppercased())
                .font(.caption)
                .fontWeight(.bold)
                .tracking(1.5)
                .foregroundColor(primaryGreen)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(primaryGreen.opacity(0.1))
                .clipShape(Capsule())

            Text(destination.name)
                .font(.system(size: 30, weight: .bold))
                .foregroundColor(.primary)
                .fixedSize(
                    horizontal: false,
                    vertical: true
                )

            Label(
                destination.location,
                systemImage: "mappin.and.ellipse"
            )
            .font(.subheadline)
            .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Description Section

    private var descriptionSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            HStack(spacing: 10) {

                RoundedRectangle(cornerRadius: 2)
                    .fill(primaryGreen)
                    .frame(width: 4, height: 24)

                Text("About this destination")
                    .font(.title3)
                    .fontWeight(.bold)
            }

            Text(destination.description)
                .font(.body)
                .foregroundColor(.secondary)
                .lineSpacing(7)
                .fixedSize(
                    horizontal: false,
                    vertical: true
                )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
