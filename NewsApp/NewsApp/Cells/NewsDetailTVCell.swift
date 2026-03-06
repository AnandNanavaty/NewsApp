//
//  NewsDetailTVCell.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 07/03/26.
//

import UIKit

class NewsDetailTVCell: UITableViewCell {

    @IBOutlet weak var imgViewNewsDetail: UIImageView!
    @IBOutlet weak var lblSourceNameNewsDetail: UILabel!
    @IBOutlet weak var lblAuthorNameNewsDetail: UILabel!
    @IBOutlet weak var lblTitleNewsDetail: UILabel!
    @IBOutlet weak var lblDescriptionNewsDetail: UILabel!
    @IBOutlet weak var lblPublishedNewsDetail: UILabel!
    @IBOutlet weak var lblContentNewsDetail: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        imgViewNewsDetail.contentMode = .scaleAspectFill
    }
}
