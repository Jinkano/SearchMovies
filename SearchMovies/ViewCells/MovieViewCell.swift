//
//  MovieViewCell.swift
//  SearchMovies
//
//  Created by Mananas on 4/12/25.
//

import UIKit

class MovieViewCell: UITableViewCell {

    @IBOutlet weak var ivImgaeMovie: UIImageView!
    @IBOutlet weak var lblYearMovie: UILabel!
    @IBOutlet weak var lblNameMovie: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    /**/
    
    func render(with movie: DataMovie){
        lblNameMovie.text = movie.Title
        lblYearMovie.text = movie.Year
        ivImgaeMovie.loadFrom(url: movie.Poster)
    }
    
}
