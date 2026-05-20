//
//  BMICategory.swift
//  BMI Calculator
//
//  Created by Adel Nabil on 20/05/2026.
//  Copyright © 2026 Angela Yu. All rights reserved.
//

import UIKit

enum BMICategory {
    case underweight
    case normalWeight
    case overweight
    case moderatelyObese
    case severelyObese
    case verySeverelyObese
    
    // Text description as shown in the chart's legend
    var description: String {
        switch self {
        case .underweight:         return "Underweight"
        case .normalWeight:        return "Normal weight"
        case .overweight:          return "Overweight"
        case .moderatelyObese:     return "Moderately obese"
        case .severelyObese:       return "Severely obese"
        case .verySeverelyObese:   return "Very severely obese"
        }
    }
    
    // Custom colors precisely matched to the chart image
    var color: UIColor {
        switch self {
        case .underweight:
            return UIColor(red: 0.68, green: 0.88, blue: 0.97, alpha: 1.0) // Light Blue
        case .normalWeight:
            return UIColor(red: 0.58, green: 0.90, blue: 0.58, alpha: 1.0) // Light Green
        case .overweight:
            return UIColor(red: 0.99, green: 0.95, blue: 0.53, alpha: 1.0) // Light Yellow
        case .moderatelyObese:
            return UIColor(red: 1.00, green: 0.82, blue: 0.54, alpha: 1.0) // Orange/Peach
        case .severelyObese:
            return UIColor(red: 1.00, green: 0.65, blue: 0.53, alpha: 1.0) // Darker Peach/Coral
        case .verySeverelyObese:
            return UIColor(red: 1.00, green: 0.53, blue: 0.53, alpha: 1.0) // Red/Pink
        }
    }
}
