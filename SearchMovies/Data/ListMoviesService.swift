//
//  RecipeProvider.swift
//  RecipeApp-iOS
//
//  Created by Mananas on 3/12/25.
//

import Foundation

// 1. Protocolo (Equivalente a la interfaz ListMoviesService)
protocol ListMoviesService {
    func getAllMovies(query: String) async throws -> ListMovies
    func getMovieById(id: String) async throws -> DataMovie
}

// 2. Implementación de la API
final class OMDbService: ListMoviesService {
    
    // La clave API y la URL base se definen una sola vez
    private let baseURL = "https://www.omdbapi.com/"
    private let apiKey = "319f3a0" // Usamos tu clave
    
    // Singleton (Equivalente al companion object getInstance())
    static let shared = OMDbService()
    private init() {} // Hace que el inicializador sea privado para asegurar que solo se use 'shared'
    
    // Función genérica para manejar la petición y decodificación
    private func performRequest<T: Decodable>(url: URL) async throws -> T {
        // En Swift moderno, usamos la concurrencia async/await (como 'suspend' en Kotlin)
        // URLSession.shared.data(from: ) reemplaza al cliente OkHttp + Retrofit call.
        let (data, response) = try await URLSession.shared.data(from: url)
        
        // Manejo de errores básicos (Equivalente a la interceptor de OkHttp)
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            // Se puede crear un error personalizado si se necesita más detalle
            throw URLError(.badServerResponse)
        }
        
        // Decodificación JSON (Equivalente a GsonConverterFactory)
        let decoder = JSONDecoder()
        // Opcional: imprimir el cuerpo (body) para debug, similar a HttpLoggingInterceptor.Level.BODY
        // print(String(data: data, encoding: .utf8) ?? "No se pudo imprimir el cuerpo")
        
        return try decoder.decode(T.self, from: data)
    }

    // Método getAllMovies (Equivalente al suspend fun getAllMovies)
    func getAllMovies(query: String) async throws -> ListMovies {
        // Construye la URL con los parámetros de consulta (query)
        guard var urlComponents = URLComponents(string: baseURL) else {
            throw URLError(.badURL)
        }
        
        // Parámetros: ?s=query&apikey=319f3a0
        urlComponents.queryItems = [
            URLQueryItem(name: "s", value: query),
            URLQueryItem(name: "apikey", value: apiKey)
        ]
        
        guard let url = urlComponents.url else {
            throw URLError(.badURL)
        }
        
        return try await performRequest(url: url)
    }

    // Método getMovieById (Equivalente al suspend fun getMovieById)
    func getMovieById(id: String) async throws -> DataMovie {
        // Construye la URL con los parámetros de consulta (query)
        guard var urlComponents = URLComponents(string: baseURL) else {
            throw URLError(.badURL)
        }
        
        // Parámetros: ?i=id&apikey=319f3a0
        urlComponents.queryItems = [
            URLQueryItem(name: "i", value: id),
            URLQueryItem(name: "apikey", value: apiKey)
        ]
        
        guard let url = urlComponents.url else {
            throw URLError(.badURL)
        }
        
        return try await performRequest(url: url)
    }
}
