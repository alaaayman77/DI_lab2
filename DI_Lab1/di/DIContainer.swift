//
//  DIContainer.swift
//  DI_Lab1
//
//  Created by Alaa Ayman on 14/06/2026.
//

class DIContainer {
    static let shared = DIContainer()
   
       
    private init(){}
    
    func resolveService() -> MockMovieService{
        return MockMovieService()
    }
    
    func resloveRepo() -> MovieRepo{
        return MovieRepo(movieService: resolveService())
    }
    
    func resloveUseCase() -> MovieUseCase{
        return MovieUseCase(movieRepo: resloveRepo())
    }
    
    func resolveViewModel() -> MovieViewModel{
        return MovieViewModel(movieUseCase: resloveUseCase())
    }
    func resolveMovieView() -> ContentView {
        let viewmodel = resolveViewModel()
        return ContentView(model: viewmodel)
        }
}

