//
//  ViewController.swift
//  MVC
//
//  Created by AzatSayadov on 22.06.2026.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {
    var buttonShare = UIButton()
    var textField = UITextField()
    var activityViewController: UIActivityViewController? = nil
    override func viewDidLoad() {
        super.viewDidLoad()
        self.createTextField()
        self.shareButton()
    }
    
    func createTextField() {
        self.textField.frame = CGRect(x: 0, y: 0, width: 200, height: 30)
        self.textField.center = self.view.center
//        self.textField.backgroundColor = .lightGray
//        self.textField.textColor = .black
        self.textField.placeholder = "Enter text"
        self.textField.borderStyle = UITextField.BorderStyle.roundedRect
        self.textField.becomeFirstResponder()
        self.view.addSubview(self.textField)
    }
    func shareButton() {
        self.buttonShare = UIButton(type: .roundedRect)
        self.buttonShare.frame = CGRect(x: 50, y: 350, width: 200, height: 30)
        self.buttonShare.setTitle("Share", for: .normal)
        self.buttonShare.addTarget(self, action: #selector(shareText), for: .touchUpInside)
        self.view.addSubview(self.buttonShare)
    }
    
    @objc
    func shareText() {
        let text = self.textField.text ?? ""
        
        if text.isEmpty {
            let alertController = UIAlertController(title: "Error", message: "Please enter text", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .default, handler: nil)
            alertController.addAction(action)
            self.present(alertController, animated: true, completion: nil)
        }
        self.activityViewController = UIActivityViewController(activityItems: [self.textField.text ?? "nil"], applicationActivities: nil)
        self.present(self.activityViewController!, animated: true)
    }
}
