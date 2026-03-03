//
//  ViewController.swift
//  M6Initalizers_Nicolai
//
//  Created by Arnett, Nicolai D. on 2/26/26.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var modeControl: UISegmentedControl!
    
    @IBOutlet weak var nameField: UITextField!
    @IBOutlet weak var ageField: UITextField!
    @IBOutlet weak var resultLabel: UILabel!
    @IBAction func resultTapped(_ sender: Any) {
        let nameRaw = nameField.text ?? ""
        let ageRaw = ageField.text ?? ""
        
        switch modeControl.selectedSegmentIndex {
        case 0://designated init
            guard !nameRaw.isEmpty, !ageRaw.isEmpty else{
                showAlert(title: "Missing input", message: "Age must be a number.")
                return
            }
            guard let age = Int(ageRaw) else{
                return
            }
            let p = Person(name: nameRaw, age: ageRaw)
            resultLabel.text = "Designated -> \(p.name), \(p.age)"
        
        
        
        case 1:
            let p = Person()
            resultLabel.text = "Convenience 1 -> \(p.name), \(p.age)"
            
        let p = Person(name: nameRaw)
        resultLabel.text = "Convenience 2 -> \(p.name), \(p.age)"
            
            if let age = Int(ageRaw){
                let p = Person(name: nameRaw, using: ageRaw)
                resultLabel.text = "convenience 3 -> \(p.name), \(p.age)"
            }
            else{
                
            }
        case 2:
            let vp = ValidatedPerson(name: nameRaw, age: ageRaw)
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
func showAlert(){
    let alert = UIAlertController(title: title, message: message, perferredStyle: .alert)
    let okAction = UIAlertAction(title: "OK", style: .default)
    alert.addAction(okAction)
    present(alert, animated: true)
}

    class ValidatedPerson{
        let name: String
        let age: Int
        
        init?(name: String, age: Int){
            guard !name.isEmpty, age > 0 else{
                return nil
            }
            self.name = name
            self.age = age
        }
    }


}

