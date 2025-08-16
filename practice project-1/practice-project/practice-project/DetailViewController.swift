//
//  DetailViewController.swift
//  practice-project
//
//  Created by Praveen Agarwal on 16/08/25.
//

import UIKit

class DetailViewController: UIViewController {
    var selectedImage: String?
    @IBOutlet var imageView: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let selectedImage else { return }
        imageView.image = UIImage(named: selectedImage)
        imageView.layer.borderWidth = 1
        imageView.layer.borderColor = UIColor.lightGray.cgColor
        
        title = selectedImage.replacingOccurrences(of: "@2x.png", with: "")
        navigationItem.largeTitleDisplayMode = .never
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .action, target: self, action: #selector(shareTapped))
    }
    
    @objc func shareTapped() {
        guard let selectedImage, let image = imageView.image?.pngData() else { return }
        
        let activityVC = UIActivityViewController(activityItems: [image, selectedImage.replacingOccurrences(of: "@2x.png", with: "")], applicationActivities: [])
        activityVC.popoverPresentationController?.barButtonItem = navigationItem.rightBarButtonItem
        present(activityVC, animated: true)
    }
}
