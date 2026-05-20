//
//  ViewController.swift
//  BMI Calculator
//
//  Created by Angela Yu on 21/08/2019.
//  Copyright © 2019 Angela Yu. All rights reserved.
//

import UIKit

class CalculatorViewController: UIViewController {

    @IBOutlet weak var heightLabel: UILabel!
    @IBOutlet weak var weightLabel: UILabel!
    
    @IBOutlet weak var heightSlider: UISlider!
    @IBOutlet weak var weightSlider: UISlider!
    
    
    var calculatorBrain :CalculatorBrain = CalculatorBrain()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        let initialHeight: Float = 1.75
        let initialWeight: Float = 70.0
        
        heightSlider.value = initialHeight
        heightLabel.text = String(format: "%.2f", initialHeight) + "m"
        
        weightSlider.value = initialWeight
        weightLabel.text = String(format: "%.2f", initialWeight) + "kg"
        calculateBMI()
    }

    @IBAction func heightSliderChanged(_ sender: UISlider) {
        let value = sender.value
        let text = String(format: "%.2f", value) + "m"
        heightLabel.text = text
    }
    
    @IBAction func weightSliderChanged(_ sender: UISlider) {
        let value = sender.value
        let text = String(format: "%.2f", value) + "kg"
        weightLabel.text = text

    }
    
    @IBAction func calculateButtonPressed(_ sender: UIButton) {
        calculateBMI()
        performSegue(withIdentifier: "goToResults", sender: self)
        
    }
    
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.destination is ResultViewController {
            let destinationVC = segue.destination as! ResultViewController
            
            destinationVC.bmiValue = calculatorBrain.getBMIValue()
            destinationVC.valueDescription = calculatorBrain.getBMIDescription()
            destinationVC.valueColor =  calculatorBrain.getBMIColor()
        }
    }
    
    
    func calculateBMI() {
        let height = heightSlider.value
        let weight = weightSlider.value
        calculatorBrain.calculateBMI(height: height, weight: weight)
    }
    
}

