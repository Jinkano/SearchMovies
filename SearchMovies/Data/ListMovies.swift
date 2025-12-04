//
//  RecipeResponse.swift
//  RecipeApp-iOS
//
//  Created by Mananas on 3/12/25.
//

import Foundation

struct ListMovies: Codable {
    // La propiedad debe llamarse "Search" para coincidir con la clave JSON
    // sin usar CodingKey.
    let Search: [DataMovie]
    // Opcionalmente, puedes añadir 'Response' si la API lo devuelve para verificar el éxito.
    let Response: String
}

// Equivale a DataMovie.kt
struct DataMovie: Codable {
    
    // Propiedades de la lista:
    let imdbID: String
    let Title: String
    let Year: String
    let Poster: String
    
    let Plot: String?
    let Runtime: String?
    let Director: String?
    let Genre: String?
    let Country: String?
}

/*import Foundation

struct MovieResponse: Codable {
    let movie: [DataMovie]
}

struct DataMovie: Codable {
    let imdbID: String
    let Title: String
    let Year: String
    let Plot: String
    let Runtime: String
    let Director: String
    let Genre: String
    let Country: String
    let Poster: String
}*/
