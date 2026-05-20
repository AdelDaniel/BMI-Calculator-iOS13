//
//  CalculatorBrain.swift
//  BMI Calculator
//
//  Created by Adel Nabil on 20/05/2026.
//  Copyright © 2026 Angela Yu. All rights reserved.
//

import UIKit

struct CalculatorBrain {
    
    var bMI: BMI?
    
    func getBMIValue() -> Float {
        return bMI?.value ?? 0.0
    }
    
    func getBMIDescription() -> String {
        return bMI?.description ?? "Not specified"
    }
    
    func getBMIColor() -> UIColor {
        return bMI?.color ?? .blue
    }
    
    
    mutating func calculateBMI(height: Float, weight: Float){
        let value = weight / (height * height)
        let details = getBMIDetails(for: value)
        bMI = BMI(value: value, description: details.text, color: details.color)
    }
    
    
    /// Determines the BMI category based on the standard index ranges shown on the chart.
    /// - Parameter value: The calculated Body Mass Index value.
    /// - Returns: A tuple containing the category text and its corresponding color.
    func getBMIDetails(for value: Float) -> (text: String, color: UIColor) {
        let category: BMICategory
        
        if value < 18.5 {
            category = .underweight
        } else if value < 25.0 {
            category = .normalWeight
        } else if value < 30.0 {
            category = .overweight
        } else if value < 35.0 {
            category = .moderatelyObese
        } else if value < 40.0 {
            category = .severelyObese
        } else {
            category = .verySeverelyObese
        }
        
        return (category.description, category.color)
    }
    
}
