//
//  ResultViewController.swift
//  BMI Calculator
//
//  Created by Adel Nabil on 18/05/2026.
//  Copyright © 2026 Angela Yu. All rights reserved.
//

import UIKit

class ResultViewController: UIViewController {
    
    @IBOutlet weak var bmiLabel: UILabel!
    @IBOutlet weak var adviceLabel: UILabel!
    
    
    var bmiValue: Float = 0
    var valueDescription: String = ""
    var valueColor: UIColor = .blue
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        bmiLabel.text = String(format: "%.1f" , bmiValue)
        adviceLabel.text = valueDescription
        view.backgroundColor = valueColor
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    @IBAction func recalculatePressed(_ sender: UIButton) {
        dismiss(animated: true)
    }
    
}
