//
//  ViewController.swift
//  M5Segue
//
//  Created by Settimi, Niccolo B. on 2/19/26.
//

import UIKit

class FirstViewController: UIViewController {
    @IBOutlet weak var nameInput: UITextField!
    @IBOutlet weak var statusLabel: UILabel!
    
    @IBAction func actionSegue(_ sender: Any) {
        statusLabel.text = "Action Segue Triggered"
        
        guard let name = nameInput.text, !name.isEmpty else {
            showNameAlert()
            return
        }
    }
    
    @IBAction func manualSegue(_ sender: Any) {
        statusLabel.text = "Manual Segue Triggered"
        
        guard let name = nameInput.text, !name.isEmpty else {
            showNameAlert()
            return
        }
        
        performSegue(withIdentifier: "ManualSegue", sender: self)
    }
    
    @IBAction func programmaticSegue(_ sender: Any) {
        statusLabel.text = "Programmatic Triggered"
        
        guard let name = nameInput.text, !name.isEmpty else {
            showNameAlert()
            return
        }
        
        let sb = storyboard ?? UIStoryboard(name: "Main", bundle: nil)
        
        guard let vc = sb.instantiateViewController(withIdentifier: "SecondViewController") as? SecondViewController else
        {
            return
        }
        
        vc.recievedTitle = "Programmatic"
        vc.recievedTitle = name
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
    
    @IBAction func unwindSegue(_ sender: UIStoryboardSegue)
    {
        statusLabel.text = "Unwind Triggered"
    }
    
    func showNameAlert()
    {
        let alert =  UIAlertController(title: "Hold on!", message: "Please enter your name", preferredStyle: .alert)
        let action = UIAlertAction(title: "OK", style: .default)
        alert.addAction(action)
        present(alert, animated: true)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let dest = segue.destination as? SecondViewController
        {
            if let id = segue.identifier
            {
                dest.recievedTitle = id
            }
            else
            {
                dest.recievedTitle = "No Id"
            }
            
            if let name = nameInput.text
            {
                dest.recievedName = name
            }
            else
            {
                dest.recievedName = "No Name"
            }
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        nameInput.layer.cornerRadius = 10
        nameInput.clipsToBounds = true
        nameInput.layer.borderWidth = 1
        
        statusLabel.layer.cornerRadius = 10
        statusLabel.clipsToBounds = true
        statusLabel.layer.borderWidth = 1
    }


}

