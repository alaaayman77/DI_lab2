//
//  DI_Lab1App.swift
//  DI_Lab1
//
//  Created by Alaa Ayman on 14/06/2026.
//

import SwiftUI

@main
struct DI_Lab1App: App {
    let factory = MovieModuleFactory(container: DIContainer.shared)
    var body: some Scene {
        WindowGroup {
            factory.makeMovieView()
        }
    }
}
