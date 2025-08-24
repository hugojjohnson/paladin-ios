//
//  ShieldConfigurationExtension.swift
//  MyScreenTimeConfiguration
//
//  Created by Hugo Johnson on 24/8/2025.
//

import ManagedSettings
import ManagedSettingsUI
import UIKit

extension UIColor {
    static let lightBlue = UIColor(red: 0.298, green: 0.514, blue: 0.933, alpha: 1.0)
}


// Override the functions below to customize the shields used in various situations.
// The system provides a default appearance for any methods that your subclass doesn't override.
// Make sure that your class name matches the NSExtensionPrincipalClass in your Info.plist.
class ShieldConfigurationExtension: ShieldConfigurationDataSource {
    func imageWithText(_ text: String, font: UIFont, color: UIColor) -> UIImage? {
        let size = CGSize(width: 100, height: 100) // Adjust size as needed
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        let rect = CGRect(origin: .zero, size: size)
        text.draw(in: rect, withAttributes: [.font: font, .foregroundColor: color])
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return image
    }
    
    override func configuration(shielding application: Application) -> ShieldConfiguration {
        // Customize the shield as needed for applications.
//        let subtitle = ShieldConfiguration.Label.init(text: "Awesome subtitle!", color: UIColor.red)
//        return ShieldConfiguration(subtitle: subtitle)
        let iconImage = imageWithText("你", font: UIFont.systemFont(ofSize: 95.0), color: UIColor.lightBlue) ?? UIImage(systemName: "stopwatch")
        return ShieldConfiguration(
            backgroundBlurStyle: .extraLight,
            backgroundColor: .white,
            icon: iconImage?.withAlignmentRectInsets(UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)),
            title: ShieldConfiguration.Label(text: "Do your hanzi!", color: UIColor.lightBlue),
            subtitle: ShieldConfiguration.Label(text: "check back once you've done your task for today.", color: .black)
        )

    }
    
    override func configuration(shielding application: Application, in category: ActivityCategory) -> ShieldConfiguration {
        // Customize the shield as needed for applications shielded because of their category.
        return ShieldConfiguration(
            backgroundBlurStyle: .systemThickMaterial,
            backgroundColor: .white,
            icon: UIImage(systemName: "stopwatch"),
            title: ShieldConfiguration.Label(text: "You are in a Present Session", color: .yellow)
        )
    }
    
    override func configuration(shielding webDomain: WebDomain) -> ShieldConfiguration {
        // Customize the shield as needed for web domains.
        ShieldConfiguration()
    }
    
    override func configuration(shielding webDomain: WebDomain, in category: ActivityCategory) -> ShieldConfiguration {
        // Customize the shield as needed for web domains shielded because of their category.
        ShieldConfiguration()
    }
}
