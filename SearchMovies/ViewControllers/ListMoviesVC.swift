//
//  ViewController.swift
//  SearchMovies
//
//  Created by Mananas on 4/12/25.
//

import UIKit

class ListMoviesVC: UIViewController, UITableViewDataSource
{
    
    /**/
    @IBOutlet weak var tvMovies: UITableView!
    
    //
    var movie: [DataMovie] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        tvMovies.dataSource = self
        
        fetchMovies(searchMovie: "Ip Man")
        //fetchMovieDetail(id: "tt0111161")
    }
    
    /**/
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return movie.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "MovieCell", for: indexPath) as! MovieViewCell
        let movie = movie[indexPath.row]
        cell.render(with: movie)
        return cell
    }
    
    /**/

    func fetchMovies(searchMovie: String) {
        // Usamos Task para llamar a una función async/await desde un contexto síncrono
          
        Task {
            do {
                let result = try await OMDbService.shared.getAllMovies(query: searchMovie)
                
                print("Películas encontradas: \(result.Search)")//.count)")
                // Actualiza la UI en el hilo principal
                await MainActor.run {
                     self.movie = result.Search
                    tvMovies.reloadData()
                }
            } catch {
                print("Error al obtener películas: \(error)")
            }
        }
    }

    // Para obtener detalle
    func fetchMovieDetail(id: String) {
        Task {
            do {
                let movieDetail = try await OMDbService.shared.getMovieById(id: id)
                print("Detalle de la película: \(movieDetail.Title), Trama: \(movieDetail.Plot ?? "N/A")")
            } catch {
                print("Error al obtener detalle: \(error)")
            }
        }
    }
    
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let detailViewController = segue.destination as! DetailMovieVC
        let indexPath = tvMovies.indexPathForSelectedRow!
        let movie = movie[indexPath.row]
        detailViewController.movie = movie
        tvMovies.deselectRow(at: indexPath, animated: true)
    }
    
}

