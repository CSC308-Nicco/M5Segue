//
//  SecondViewController.swift
//  M5Segue
//
//  Created by Settimi, Niccolo B. on 2/19/26.
//

import UIKit

class SecondViewController: UIViewController {

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    
    @IBOutlet weak var backgroundImageView: UIImageView!
    
    var recievedTitle: String = "SecondPage"
    var recievedName: String = "Unknown"
    
    @IBAction func imageBtn(_ sender: Any) {
        backgroundImageView.image = UIImage(named: "background")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        titleLabel.text = recievedTitle
        nameLabel.text = recievedName
    }

}
