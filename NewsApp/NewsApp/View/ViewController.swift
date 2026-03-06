//
//  ViewController.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 06/03/26.
//

import UIKit
import Combine

class ViewController: UIViewController {

    let viewModel = NewsViewModel()
    private var cancellables = Set<AnyCancellable>()
    var searchWorkItem: DispatchWorkItem?
    let activityIndicator = UIActivityIndicatorView(style: .large)
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var txtSearch: UITextField!
    @IBOutlet weak var btnCross: UIButton!
    
    //MARK: View life cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupUI()
        self.bindViewModel()
        viewModel.fetchNews(searchText: "all", sortBy: "business")
        txtSearch.addTarget(self,action: #selector(textFieldDidChange(_:)),for: .editingChanged)
    }
    func setupUI() {
        txtSearch.delegate = self
        activityIndicator.center = view.center
        activityIndicator.hidesWhenStopped = true
        view.addSubview(activityIndicator)
    }
    
    //MARK: Binding View model
    
    func bindViewModel() {
        viewModel.$articles.receive(on: DispatchQueue.main).sink { [weak self] _ in
            self?.tableView.reloadData()
        }.store(in: &cancellables)
        
        viewModel.$isLoading.receive(on: DispatchQueue.main).sink { [weak self] loading in
            if loading {
                self?.activityIndicator.startAnimating()
            } else {
                self?.activityIndicator.stopAnimating()
            }
        }
        .store(in: &cancellables)
    }
    
    //MARK: Search text
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        
        searchWorkItem?.cancel()
        let requestWorkItem = DispatchWorkItem { [weak self] in
            let textSearch = textField.text?.isEmpty == false ? textField.text! : "all"
            self?.viewModel.fetchNews(searchText: textSearch, sortBy: "business")
        }
        searchWorkItem = requestWorkItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5,
                                      execute: requestWorkItem)
    }
    
    //MARK: Button click actions
    
    @IBAction func btnCrossAction(_ sender: UIButton) {
        txtSearch.text = ""
        viewModel.fetchNews(searchText: "all", sortBy: "business")
    }
    
    @IBAction func btnCategoriesAction(_ sender: UIButton) {
        let actionSheet = UIAlertController.actionSheet(
            title: "Select Option",
            message: "Choose one",
            actions: ["Popularity", "Business"],
            sourceView: sender
        ) { [weak self] index in

            switch index {
            case 0:
                self?.viewModel.fetchNews(searchText: "all", sortBy: "popularity")
            case 1:
                self?.viewModel.fetchNews(searchText: "all", sortBy: "business")                            
            default:
                break
            }
        }
        present(actionSheet, animated: true)
    }
    
    @IBAction func btnBookmarkAction(_ sender: UIButton) {
        let objBookmarkVC = self.storyboard?.instantiateViewController(withIdentifier: "BookMarkViewController") as! BookMarkViewController
        self.navigationController?.pushViewController(objBookmarkVC, animated: true)
    }
}

//MARK: TableView delegate & data source methods

extension ViewController : UITableViewDelegate , UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.articles.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let aCell = tableView.dequeueReusableCell(withIdentifier: "NewsInfoTVCell", for: indexPath) as! NewsInfoTVCell
        let article = viewModel.articles[indexPath.row]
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
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let aNewsDetailVC = self.storyboard?.instantiateViewController(withIdentifier: "NewInfoDetailViewController") as! NewInfoDetailViewController
        aNewsDetailVC.article = viewModel.articles[indexPath.row]
        self.navigationController?.pushViewController(aNewsDetailVC, animated: true)
    }
}

//MARK: TextField delegate method

extension ViewController : UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}

