//
//  NewsAppTests.swift
//  NewsAppTests
//
//  Created by Anand Nanavaty on 06/03/26.
//

import XCTest
@testable import NewsApp

final class NewsAppTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    func testViewModelInitialization() {
        let viewModel = NewsViewModel()
        XCTAssertNotNil(viewModel)
        XCTAssertEqual(viewModel.articles.count, 0)
    }
    func testFetchNewsSuccess() {
        
        let expectation = XCTestExpectation(description: "Fetch News Success")
        let viewModel = NewsViewModel()
        let cancellable = viewModel.$articles
            .dropFirst()
            .sink { articles in
                XCTAssertGreaterThan(articles.count, 0)
                expectation.fulfill()
            }
        viewModel.fetchNews(searchText: "all", sortBy: "business")
        wait(for: [expectation], timeout: 5)
        cancellable.cancel()
    }
    func testLoadingState() {
        
        let expectation = XCTestExpectation(description: "Loading State")
        let viewModel = NewsViewModel()
        let cancellable = viewModel.$isLoading.dropFirst().sink { isLoading in
                XCTAssertTrue(isLoading)
                expectation.fulfill()
        }
        viewModel.fetchNews(searchText: "all", sortBy: "business")
        wait(for: [expectation], timeout: 5)
        cancellable.cancel()
    }
    func testEmptyArticles() {        
        let response = NewsResponse(
            status: "ok",
            totalResults: 0,
            articles: []
        )
        XCTAssertEqual(response.articles.count, 0)
    }
    func testViewModelDeallocation() {
        var viewModel: NewsViewModel? = NewsViewModel()
        weak var weakViewModel = viewModel
        viewModel = nil
        XCTAssertNil(weakViewModel)
    }
}

