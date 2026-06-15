//
//  MovieViewModel.swift
//  DI_Lab1
//
//  Created by Alaa Ayman on 14/06/2026.
//
import Combine
class MovieViewModel : ObservableObject {
    @Published var movies : [Movie] = []
     var movieUseCase : MovieUseCaseProtocol
    init(movieUseCase : MovieUseCaseProtocol){
        self.movieUseCase = movieUseCase
    }
    func loadMovies() async throws {
        self.movies = try await movieUseCase.fetchMovies()
    }
}
