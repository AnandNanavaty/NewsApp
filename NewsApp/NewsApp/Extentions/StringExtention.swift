//
//  StringExtention.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 07/03/26.
//

import Foundation

extension String {
    
    func toDisplayDate() -> String {
        
        let inputFormatter = ISO8601DateFormatter()
        
        guard let date = inputFormatter.date(from: self) else {
            return self
        }
        
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "dd MMM yyyy"
        
        return outputFormatter.string(from: date)
    }
}
