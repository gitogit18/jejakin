//
//  AboutView.swift
//  JejakIn
//
//  Created by Anggito Sulistyo on 25/11/26.
//

import SwiftUI

struct AboutView: View {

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

            VStack(spacing: 28) {

                // MARK: - Header

                VStack(alignment: .leading, spacing: 8) {

                    Text("About JejakIn")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(primaryGreen)

                    Text("Get to know the developer behind JejakIn.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // MARK: - Profile

                VStack(spacing: 14) {
                    
                    Image("profile_photo")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())
                        .overlay {
                            Circle()
                                .stroke(Color.white, lineWidth: 4)
                        }
                        .shadow(color: .black.opacity(0.12), radius: 8, y: 4)

                    Text("Anggito Sulistyo Adi")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Informatics Graduate")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Label(
                        "Universitas Islam Indonesia",
                        systemImage: "graduationcap.fill"
                    )
                    .font(.caption)
                    .foregroundColor(primaryGreen)
                }
                .frame(maxWidth: .infinity)
                .padding(24)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 22))

                // MARK: - About Developer

                VStack(alignment: .leading, spacing: 12) {

                    Text("About Me")
                        .font(.title3)
                        .fontWeight(.bold)

                    Text(
                        "An Informatics graduate with an interest in mobile application development, UI/UX design, and digital technology."
                    )
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineSpacing(6)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(22)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 22))

                // MARK: - About App

                VStack(alignment: .leading, spacing: 14) {

                    Text("About the App")
                        .font(.title3)
                        .fontWeight(.bold)

                    HStack(spacing: 14) {

                        Image(systemName: "map.fill")
                            .font(.system(size: 30))
                            .foregroundColor(primaryGreen)

                        VStack(alignment: .leading, spacing: 5) {

                            Text("JejakIn")
                                .font(.headline)

                            Text("Explore Indonesia, one journey at a time.")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    Divider()

                    Text(
                        "JejakIn is a travel discovery application designed to introduce the beauty of Indonesian destinations, cultures, and nature."
                    )
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineSpacing(6)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(22)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 22))

                // MARK: - Version

                Text("JejakIn • Version 1.0.0")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.bottom, 20)
            }
            .padding(20)
        }
        .background(backgroundColor)
        .toolbar(.hidden, for: .navigationBar)
    }
}
