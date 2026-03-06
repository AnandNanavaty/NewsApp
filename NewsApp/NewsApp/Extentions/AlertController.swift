//
//  AlertController.swift
//  NewsApp
//
//  Created by Anand Nanavaty on 07/03/26.
//

import UIKit

extension UIAlertController {
    
    static func showAlert(
        on viewController: UIViewController,
        title: String,
        message: String,
        actions: [(title: String, style: UIAlertAction.Style, handler: (() -> Void)?)]
    ) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        for action in actions {
            let alertAction = UIAlertAction(title: action.title, style: action.style) { _ in
                action.handler?()
            }
            alert.addAction(alertAction)
        }
        viewController.present(alert, animated: true)
    }
    static func actionSheet(title: String?,
                            message: String?,
                            actions: [String],
                            sourceView: UIView,
                            completion: @escaping (Int) -> Void) -> UIAlertController {
        
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .actionSheet)
        for (index, actionTitle) in actions.enumerated() {
            let action = UIAlertAction(title: actionTitle, style: .default) { _ in
                completion(index)
            }
            alert.addAction(action)
        }
        let cancel = UIAlertAction(title: "Cancel", style: .cancel)
        alert.addAction(cancel)
        
        // For iPad.
        if let popover = alert.popoverPresentationController {
            popover.sourceView = sourceView
            popover.sourceRect = sourceView.bounds
        }
        return alert
    }
}
