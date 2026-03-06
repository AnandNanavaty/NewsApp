//
//  NewsViewModel.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 06/03/26.
//

import Foundation
import Combine

class NewsViewModel: ObservableObject {
    
    @Published var articles: [Article] = []
    @Published var isLoading: Bool = false
    
    private var cancellables = Set<AnyCancellable>()
    
    func fetchNews(searchText : String, sortBy : String) {
        
        guard let url = URL(string: "\(kBaseURL)q=\(searchText)&from=2026-03-05&to=2026-03-05&sortBy=\(sortBy)&apiKey=\(kAPIKey)")
        else { return }
        
        self.isLoading = true
        URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: NewsResponse.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .sink { completion in
                self.isLoading = false
                switch completion {
                case .failure(let error):
                    print("Error:", error)
                case .finished:
                    break
                }
                
            } receiveValue: { response in
                if self.articles.count != 0 {
                    self.articles.removeAll()
                }
                self.articles = response.articles                
            }.store(in: &cancellables)
    }
}
