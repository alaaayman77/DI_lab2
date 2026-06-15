//
//  ContentView.swift
//  DI_Lab1
//
//  Created by Alaa Ayman on 14/06/2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject var model : MovieViewModel
    var body: some View {
        NavigationStack {
                List(model.movies, id: \.id) { movie in
                        Text(movie.title)
                    }
                    .navigationTitle("Movies")
                    .task {
                        do {
                            try await model.loadMovies()
                        } catch {
                            print("Error: \(error)")
                        }
                    }
                }
    }
}
#Preview {
    let factory = MovieModuleFactory(container: DIContainer.shared)
       factory.makeMovieView()
}

