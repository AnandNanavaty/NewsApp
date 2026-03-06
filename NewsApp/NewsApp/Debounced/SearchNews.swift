//
//  SearchNews.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 07/03/26.
//

import Foundation
import Combine

class SearchNews {
    
    @Published var searchText: String = ""
    private var cancellables = Set<AnyCancellable>()
    let viewModel = NewsViewModel()
    
    init() {
        $searchText.debounce(for: .milliseconds(500), scheduler: RunLoop.main).removeDuplicates().sink { text in
            self.performSearch(text)
        }.store(in: &cancellables)
    }
    func performSearch(_ query: String) {
        
    }
}
