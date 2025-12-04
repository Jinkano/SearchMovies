//
//  DetailMovieVC.swift
//  SearchMovies
//
//  Created by Mananas on 4/12/25.
//

import UIKit

class DetailMovieVC: UIViewController
{
    
    
    @IBOutlet weak var ivPoster: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblYear: UILabel!
    @IBOutlet weak var lblSinop: UILabel!
    @IBOutlet weak var lblDuration: UILabel!
    @IBOutlet weak var lblDirector: UILabel!
    
    
    var movie: DataMovie!

    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        fetchMovieDetail(id: movie.imdbID)
    }
    
    func loadData() {
        ivPoster.loadFrom(url: movie.Poster)
        lblName.text = movie.Title
        lblYear.text = movie.Year
        lblSinop.text = movie.Plot
        lblDuration.text = movie.Runtime
        lblDirector.text = movie.Director
    }
    
    // Para obtener detalle
    func fetchMovieDetail(id: String) {
        Task {
            do {
                movie = try await OMDbService.shared.getMovieById(id: id)
                DispatchQueue.main.async {
                    self.loadData()
                }
            } catch {
                print("Error al obtener detalle: \(error)")
            }
        }
    }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
