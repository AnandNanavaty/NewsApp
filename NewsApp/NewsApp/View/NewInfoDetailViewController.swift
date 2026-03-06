//
//  NewInfoDetailViewController.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 06/03/26.
//

import UIKit
import CoreData

class NewInfoDetailViewController: UIViewController {
    
    var article: Article?
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var btnBookMark: UIButton!
    
    //MARK: View life cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if isRecordSave() {
            self.btnBookMark.setImage(UIImage(systemName: "bookmark.fill"), for: .normal)
        } else {
            self.btnBookMark.setImage(UIImage(systemName: "bookmark"), for: .normal)
        }
    }
    
    //MARK: Useful Methods
    
    func openSafari(urlString: String) {
        guard let url = URL(string: urlString) else {
            return
        }
        if #available(iOS 10.0, *) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        } else {
            UIApplication.shared.openURL(url)
        }
    }
    
    func shareContent(article: Article) {
        let title = article.title ?? ""
        let author = article.author ?? ""
        guard let url = URL(string: article.url ?? "") else { return }
        
        let itemsToShare: [Any] = [title, author, url]
        let activityViewController = UIActivityViewController(activityItems: itemsToShare, applicationActivities: nil)
        activityViewController.popoverPresentationController?.sourceView = self.view
        present(activityViewController, animated: true, completion: nil)
    }
    
    //MARK: Button click actions
    
    @IBAction func btnBookMarkAction(_ sender: UIButton) {
        
        if let objArticle = article {
            
            guard let source = objArticle.source
            else { return }
            
            if isRecordSave() {
                UIAlertController.showAlert(on: self, title: "Remove Bookmark",message: "Are you sure you want to remove bookmark?",actions: [("No", .cancel, {}),("Yes", .destructive, {
                        self.deleteRecord(title: objArticle.title ?? "")
                })])
            } else {
                insertRecord(title: objArticle.title ?? "", descriptions: objArticle.description ?? "", author: objArticle.author ?? "", url: objArticle.url ?? "", sourceName: source.name ?? "", content: objArticle.content ?? "", publishedAt: objArticle.publishedAt ?? "", sourceId: source.id ?? "", urlToImage: objArticle.urlToImage ?? "")
            }
        }
    }
    
    @IBAction func btnShareAction(_ sender: UIButton) {
        if let objArticle = article {
            self.shareContent(article: objArticle)
        }
    }
    
    @IBAction func btnSafariAction(_ sender: UIButton) {
        if let objArticle = article {
            self.openSafari(urlString: objArticle.url ?? "")
        }
    }
    @IBAction func btnBackAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    //MARK: Core data useful methods
    
    func isRecordSave() -> Bool {
        if let objArticle = article {
            if !isRecordExists(title: objArticle.title ?? "") {
                return false
            } else {
                return true
            }
        }
        return false
    }
    func isRecordExists(title: String) -> Bool {
        
        let context = CoreDataManager.shared.context
        
        let request: NSFetchRequest<NewsAppDatabase> = NewsAppDatabase.fetchRequest()
        request.predicate = NSPredicate(format: "title == %@", title)
        
        do {
            let result = try context.fetch(request)
            return !result.isEmpty
        } catch {
            showToast(message: "Sorry, Please try again.")
            return false
        }
    }
    func insertRecord(title: String, descriptions: String, author: String, url : String, sourceName : String, content : String, publishedAt : String, sourceId : String, urlToImage : String) {
        
        let context = CoreDataManager.shared.context
        let article = NewsAppDatabase(context: context)
        
        article.title = title
        article.descriptions = descriptions
        article.author = author
        article.url = url
        article.sourceName = sourceName
        article.content = content
        article.publishedAt = publishedAt
        article.sourceId = sourceId
        article.urlToImage = urlToImage
        
        do {
            try context.save()
            self.btnBookMark.setImage(UIImage(systemName: "bookmark.fill"), for: .normal)
            showToast(message: "Your bookmark saved successfully.")
        } catch {
            UIAlertController.showAlert(on: self, title: "Try Again",message: "Please try after some time.",actions: [("OK", .cancel, {})])
        }
    }
    func deleteRecord(title: String) {
        
        let context = CoreDataManager.shared.context
        
        let request: NSFetchRequest<NewsAppDatabase> = NewsAppDatabase.fetchRequest()
        request.predicate = NSPredicate(format: "title == %@", title)
        do {
            let users = try context.fetch(request)
            for user in users {
                context.delete(user)
            }
            try context.save()            
            self.btnBookMark.setImage(UIImage(systemName: "bookmark"), for: .normal)
            showToast(message: "Your bookmark removed successfully.")
            
        } catch {
            UIAlertController.showAlert(on: self, title: "Try Again",message: "Please try after some time.",actions: [("OK", .cancel, {})])
        }
    }
}

//MARK: TableView delegate & data source methods

extension NewInfoDetailViewController : UITableViewDelegate , UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let aCell = tableView.dequeueReusableCell(withIdentifier: "NewsDetailTVCell", for: indexPath) as! NewsDetailTVCell
        if let objArticle = article {
            let url = URL(string: objArticle.urlToImage ?? "")
            DispatchQueue.global().async {
                if let data = try? Data(contentsOf: url!), let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        aCell.imgViewNewsDetail.image = image
                    }
                }
            }
            if let source = objArticle.source {
                aCell.lblSourceNameNewsDetail.text = "Source Name : \(source.name ?? "NA")"
            }
            aCell.lblAuthorNameNewsDetail.text = "Author Name : \(objArticle.author ?? "NA")"
            aCell.lblTitleNewsDetail.text = "Title : \(objArticle.title ?? "NA")"
            aCell.lblDescriptionNewsDetail.text = "Description : \(objArticle.description ?? "NA")"
            let textSearch = objArticle.publishedAt?.isEmpty == false ? objArticle.publishedAt! : "NA"
            aCell.lblPublishedNewsDetail.text = "Date : \(textSearch.toDisplayDate())"
            aCell.lblContentNewsDetail.text = "Content : \(objArticle.content ?? "NA")"
            
        }
        return aCell
    }
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 520.0
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

class CoreDataManager {
    static let shared = CoreDataManager()
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
}
