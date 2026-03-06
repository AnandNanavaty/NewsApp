//
//  NewsAppDatabase+CoreDataProperties.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 06/03/26.
//
//

import Foundation
import CoreData


extension NewsAppDatabase {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<NewsAppDatabase> {
        return NSFetchRequest<NewsAppDatabase>(entityName: "NewsAppDatabase")
    }

    @NSManaged public var author: String?
    @NSManaged public var title: String?
    @NSManaged public var descriptions: String?
    @NSManaged public var url: String?
    @NSManaged public var urlToImage: String?
    @NSManaged public var publishedAt: String?
    @NSManaged public var content: String?
    @NSManaged public var sourceId: String?
    @NSManaged public var sourceName: String?

}

extension NewsAppDatabase : Identifiable {

}
