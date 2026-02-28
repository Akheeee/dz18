//
//  ViewController.swift
//  dz18
//
//  Created by Akhmed Mongush on 28/02/2026.
//

import UIKit

class ViewController: UIViewController {
    
    private let label = UILabel()
    private let textField = UITextField()
    private let button = UIButton(type: .system)
    private let gesture = UITapGestureRecognizer()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties ()
        setupSubviews()
        setupConstraints()
        
    }
    
    private func setupViewProperties() {
        view.backgroundColor = .systemBackground
    }
    private func setupSubviews() {
        label.text = "What's your name?"
        label.textColor = .label
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        
        textField.borderStyle = .roundedRect
        textField.placeholder = "Enter your name"
        textField.backgroundColor = .systemGray6
        textField.keyboardType = .default
        textField.clearButtonMode = .whileEditing
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        button.translatesAutoresizingMaskIntoConstraints = false
        var config = UIButton.Configuration.filled()
        config.title = "Send"
        config.image = UIImage(systemName: "star.fill")
        config.imagePadding = 8
        config.baseBackgroundColor = .systemBlue
        config.baseForegroundColor = .white
        config.cornerStyle = .medium
        button.configuration = config
        
        gesture.numberOfTapsRequired = 1
        gesture.cancelsTouchesInView = false
        gesture.addTarget(self, action: #selector(dismissKeyboard))
                          
        view.addSubview(label)
        view.addSubview(textField)
        view.addSubview(button)
        view.addGestureRecognizer(gesture)
                          
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.bottomAnchor.constraint(equalTo: textField.topAnchor, constant: -20),
            label.widthAnchor.constraint(equalToConstant: 150),
            label.heightAnchor.constraint(equalToConstant: 30),
            
            textField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textField.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            textField.widthAnchor.constraint(equalToConstant: 200),
            textField.heightAnchor.constraint(equalToConstant: 40),
            
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor, constant: -20),
            button.heightAnchor.constraint(equalToConstant: 44)
            
            ])
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

}

