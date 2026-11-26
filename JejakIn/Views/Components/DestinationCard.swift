//
//  DestinationCard.swift
//  JejakIn
//
//  Created by Anggito Sulistyo on 25/11/26.
//

import SwiftUI

struct DestinationCard: View {

    let destination: Destination

    var body: some View {
        NavigationLink {
            DetailView(destination: destination)
        } label: {
            HStack(spacing: 14) {

                AsyncImage(url: URL(string: destination.imageURL)) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()

                    case .empty:
                        ProgressView()

                    case .failure:
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .foregroundColor(.gray)

                    @unknown default:
                        Color.gray.opacity(0.2)
                    }
                }
                .frame(width: 112, height: 112)
                .background(Color.gray.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 16))

                VStack(alignment: .leading, spacing: 8) {

                    Text(destination.name)
                        .font(.headline)
                        .foregroundColor(.primary)
                        .lineLimit(2)

                    Label(
                        destination.location,
                        systemImage: "mappin.and.ellipse"
                    )
                    .font(.caption)
                    .foregroundColor(.secondary)

                    Text(destination.category)
                        .font(.caption2)
                        .fontWeight(.semibold)
                        .foregroundColor(.orange)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.orange.opacity(0.12))
                        .clipShape(Capsule())
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(12)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
        }
        .buttonStyle(.plain)
    }
}

