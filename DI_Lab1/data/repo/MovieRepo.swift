//
//  MovieRepo.swift
//  DI_Lab1
//
//  Created by Alaa Ayman on 14/06/2026.
//
protocol MovieRepoProtocol {
    func fetchMovies() async throws -> [Movie]
}
class MovieRepo  : MovieRepoProtocol{
    var movieService : MovieServiceProtocol
    init(movieService: MovieServiceProtocol) {
        self.movieService = movieService
    }
    func fetchMovies() async throws -> [Movie] {
        return try await movieService.fetchMovies()
    }
}
