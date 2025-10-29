//
//  Enum.swift
//  IDCardReader
//
//  Created by UMUT on 28.10.2025.
//

import Foundation

enum ReadingError: LocalizedError{
    
    case nfcNotSupported
    case readingFailed
    case cancelled
    case cameraNotAvailable
    case ocrFailed
    case permissionDenied
    
    var errorDescription: String? {
        switch self {
        case .nfcNotSupported:
            return "Bu cihaz NFC desteklemiyor"
        case .readingFailed:
            return "Okuma işlemi başarısız"
        case .cancelled:
            return "İşlem iptal edildi"
        case .cameraNotAvailable:
            return "Kameraya erişilemiyor"
        case .ocrFailed:
            return "Metin tanıma başarısız"
        case .permissionDenied:
            return "İzin verilmedi"
        }
    }
    
}
