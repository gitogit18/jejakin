//
//  JejakInApp.swift
//  JejakIn
//
//  Created by Anggito Sulistyo on 25/11/26.
//


import SwiftUI

@main
struct JejakInApp: App {

    var body: some Scene {

        WindowGroup {

            TabView {

                // MARK: - Explore Tab

                HomeView()
                    .tabItem {
                        Label(
                            "Explore",
                            systemImage: "safari"
                        )
                    }

                // MARK: - About Tab

                AboutView()
                    .tabItem {
                        Label(
                            "About",
                            systemImage: "person.crop.circle"
                        )
                    }
            }
            .tint(
                Color(
                    red: 0.12,
                    green: 0.30,
                    blue: 0.25
                )
            )
        }
    }
}

