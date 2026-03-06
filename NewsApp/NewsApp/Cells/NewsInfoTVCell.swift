//
//  NewsInfoTVCell.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 06/03/26.
//

import UIKit

class NewsInfoTVCell: UITableViewCell {

    @IBOutlet weak var imgViewNews: UIImageView!
    @IBOutlet weak var lblTitleNews: UILabel!
    @IBOutlet weak var lblSourceNews: UILabel!
    @IBOutlet weak var lblPublicationDateNews: UILabel!
            
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imgViewNews.contentMode = .scaleAspectFill
    }
}
