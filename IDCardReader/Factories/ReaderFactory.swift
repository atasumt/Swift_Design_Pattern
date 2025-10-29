//
//  ReaderFactory.swift
//  IDCardReader
//
//  Created by UMUT on 29.10.2025.
//

import UIKit

class ReaderFactory {
    
    
    static func createReader(type:ReaderType, presentingViewController: UIViewController? = nil) -> IDCardReadingStrategy {
        
        switch type {
        
           case .nfc:
            return NFCReadingStrategy()
            
        case .camera:
            guard let viewController =  presentingViewController else {
                fatalError("Hata!")
            }
            return CameraReadingStrategy(presentingViewController: viewController)
            
        }
    }
}
