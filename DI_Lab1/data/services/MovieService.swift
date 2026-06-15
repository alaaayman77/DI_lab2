//
//  MovieService.swift
//  DI_Lab1
//
//  Created by Alaa Ayman on 14/06/2026.
//

import Foundation
protocol MovieServiceProtocol {
    func fetchMovies() async throws -> [Movie]
}

class MockMovieService: MovieServiceProtocol {
    func fetchMovies() async throws -> [Movie] {
       
        return [
            Movie(id: 1, title: "The Matrix"),
            Movie(id: 2, title: "Inception"),
            Movie(id: 3, title: "Interstellar")
        ]
    }
}
