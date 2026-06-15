//
//  MovieUseCase.swift
//  DI_Lab1
//
//  Created by Alaa Ayman on 14/06/2026.
//

protocol MovieUseCaseProtocol{
    func fetchMovies() async throws -> [Movie]
}
class MovieUseCase  : MovieUseCaseProtocol{
    var movieRepo : MovieRepoProtocol
    init(movieRepo: MovieRepoProtocol) {
        self.movieRepo = movieRepo
    }
    func fetchMovies() async throws -> [Movie] {
        return try await movieRepo.fetchMovies()
    }
}
