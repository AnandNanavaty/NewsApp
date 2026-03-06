//
//  NewsResponse.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 06/03/26.
//

import Foundation

//why I choose codable protocol?
//Answer : It is combination of Encodable & Decodable. You can convert your JOSN to swift struct or class and convert your swift struct or class to JSON.

struct NewsResponse: Codable {
    let status: String
    let totalResults: Int
    let articles: [Article]
}

struct Article: Codable {
    let source: Source?
    let author: String?
    let title: String?
    let description: String?
    let url: String?
    let urlToImage: String?
    let publishedAt: String?
    let content: String?
}

struct Source: Codable {
    let id: String?
    let name: String?
}
