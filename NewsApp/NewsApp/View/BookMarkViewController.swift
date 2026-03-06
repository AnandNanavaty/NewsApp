//
//  BookMarkViewController.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 07/03/26.
//

import UIKit
import CoreData

class BookMarkViewController: UIViewController {

    
    @IBOutlet weak var tblView: UITableView!
    var articles : [Article] = []
    
    //MARK: View life cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if self.fetchAllRecords().count == 0 {
            self.tblView.isHidden = true
            showToast(message: "Sorry, No records found.")
        } else {
            self.articles.removeAll()
            self.tblView.isHidden = false
            let records = fetchAllRecords()
            for record in records {
                let aSource = Source(id: record.sourceId, name: record.sourceName)
                let aArticle = Article(source: aSource, author: record.author, title: record.title, description: record.descriptions, url: record.url, urlToImage: record.urlToImage, publishedAt: record.publishedAt, content: record.content)
                articles.append(aArticle)
            }
            self.tblView.reloadData()
        }
    }
    
    //MARK: Button click actions
    
    @IBAction func btnBackAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    //MARK: Fetch records from core data
    
    func fetchAllRecords() -> [NewsAppDatabase] {
        let context = CoreDataManager.shared.context
        let request: NSFetchRequest<NewsAppDatabase> = NewsAppDatabase.fetchRequest()
        do {
            let users = try context.fetch(request)
            return users
        } catch {
            showToast(message: "Failed to fetch data, please try again.")
            return []
        }
    }
}

//MARK: Tableview delegate & data source methods

extension BookMarkViewController : UITableViewDelegate , UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return articles.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let aCell = tableView.dequeueReusableCell(withIdentifier: "NewsInfoBookMarkTVCell", for: indexPath) as! NewsInfoTVCell
        
        let article = self.articles[indexPath.row]
        aCell.lblTitleNews.text = "Title : \(article.title ?? "")"
        if let aSource = article.source {
            aCell.lblSourceNews.text = "Source Name : \(aSource.name ?? "")"
        }
        let textSearch = article.publishedAt?.isEmpty == false ? article.publishedAt! : "NA"
        aCell.lblPublicationDateNews.text = "Date : \(textSearch.toDisplayDate())"
        let url = URL(string: article.urlToImage ?? "")
        DispatchQueue.global().async {
            if let data = try? Data(contentsOf: url!), let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    aCell.imgViewNews.image = image
                }
            }
        }
        return aCell
    }
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 325.0
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
