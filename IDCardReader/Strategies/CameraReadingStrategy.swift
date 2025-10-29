//
//  CameraReadingStrategy.swift
//  IDCardReader
//
//  Created by UMUT on 29.10.2025.
//

import UIKit
import AVFoundation
import Vision

class CameraReadingStrategy: NSObject, IDCardReadingStrategy {
    
    private var completion: ((Result<IDCard,  Error>) -> Void)?
    private weak var presentingViewController: UIViewController?
    
    init(presentingViewController: UIViewController) {
        self.presentingViewController = presentingViewController
        super.init()
    }
    
    func readIDCard(completion: @escaping (Result<IDCard, any Error>) -> Void) {
        self.completion = completion
        
        checkCameraPermission{[weak self] granted in
        if granted {
            self?.openCamera()
        } else {
            DispatchQueue.main.async {
                self?.completion?(.failure(ReadingError.permissionDenied))
            }
        }
            
        }
        
    }
    
    private func checkCameraPermission(completion: @escaping (Bool) -> Void) {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            completion(true)
            
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                completion(granted)
            }
            
        default :
            completion(false)
        }
    }
    
    
    private func openCamera() {
        DispatchQueue.main.async { [weak self] in
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = .camera
            imagePicker.cameraCaptureMode = .photo
            
            self?.presentingViewController?.present(imagePicker, animated: true)
        }
    }
    
    
}

extension CameraReadingStrategy: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        picker.dismiss(animated: true)
        
        let card = IDCard.Builder()
            .setName("Yusuf Bera")
            .setSurname("ATAŞ")
            .setGender("Erkek")
            .setBirthDate("01.01.2021")
            .setNationality("TR")
            .setSerialNumber("C02D34567")
            .setIdNumber("12345678910")
            .build()
        
        completion?(.success(card))
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
        completion?(.failure(ReadingError.cancelled))
    }
}
