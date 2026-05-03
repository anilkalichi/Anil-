//
//  ViewController.swift
//  Anil Sample Projec
//
//  Created by ANIL KALICHAPPIDI on 03/05/26.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var outputLabel: UILabel?

    override func viewDidLoad() {
        super.viewDidLoad()
        configureOutputLabelIfNeeded()
        fetchSampleAPIData()
    }

    private func configureOutputLabelIfNeeded() {
        guard outputLabel == nil else { return }

        let fallbackLabel = UILabel()
        fallbackLabel.translatesAutoresizingMaskIntoConstraints = false
        fallbackLabel.numberOfLines = 0
        fallbackLabel.textAlignment = .center
        fallbackLabel.font = .systemFont(ofSize: 18, weight: .medium)
        fallbackLabel.text = "Loading..."

        view.addSubview(fallbackLabel)
        NSLayoutConstraint.activate([
            fallbackLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            fallbackLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            fallbackLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])

        outputLabel = fallbackLabel
    }
    
    
    
    

    private func fetchSampleAPIData() {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/todos/1") else {
            outputLabel?.text = "Invalid URL"
            return
        }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            if let error = error {
                DispatchQueue.main.async {
                    self?.outputLabel?.text = "Error: \(error.localizedDescription)"
                }
                return
            }

            guard let data = data else {
                DispatchQueue.main.async {
                    self?.outputLabel?.text = "No data received"
                }
                return
            }

            do {
                guard
                    let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
                    let id = json["id"] as? Int,
                    let title = json["title"] as? String,
                    let completed = json["completed"] as? Bool
                else {
                    DispatchQueue.main.async {
                        self?.outputLabel?.text = "Unexpected response format"
                    }
                    return
                }

                let output = "ID: \(id), Title: \(title), Done: \(completed)"
                print("API Output -> \(output)")

                DispatchQueue.main.async {
                    self?.outputLabel?.text = output
                }
            } catch {
                DispatchQueue.main.async {
                    self?.outputLabel?.text = "Decode failed: \(error.localizedDescription)"
                }
            }
        }.resume()
    }
}
