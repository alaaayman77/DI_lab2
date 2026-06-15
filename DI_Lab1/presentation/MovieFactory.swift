//
//  MovieFactory.swift
//  DI_Lab1
//
//  Created by Alaa Ayman on 15/06/2026.
//

import SwiftUI


protocol MovieFactoryProtocol {
    func makeMovieView() -> ContentView
}

class MovieModuleFactory: MovieFactoryProtocol {

    private let container: DIContainer
    
    init(container: DIContainer) {
        self.container = container
    }
    
  
    func makeMovieView() -> ContentView {
     
 //       let viewModel = container.resolveViewModel()
        return container.resolveMovieView()
    }
}
