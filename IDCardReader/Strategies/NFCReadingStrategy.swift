//
//  NFCReadingStrategy.swift
//  IDCardReader
//
//  Created by UMUT on 28.10.2025.
//

import CoreNFC

class NFCReadingStrategy: NSObject, IDCardReadingStrategy{
    
    private var completion: ((Result<IDCard,  Error>) -> Void)?
    
    func readIDCard(completion: @escaping (Result<IDCard, any Error>) -> Void) {
        self.completion = completion
        
        guard NFCNDEFReaderSession.readingAvailable else {
            DispatchQueue.main.async {
                completion(.failure(ReadingError.nfcNotSupported))
            }
            return
        }
        
        let session = NFCNDEFReaderSession(
            delegate: self,
            queue: DispatchQueue.global(qos: .userInitiated),
            invalidateAfterFirstRead: true
        )
        
        session.alertMessage = "Kimlik kartınızı cihazın arkasına yaklaştırın"
        session.begin()
        
    }
    
    
}

extension NFCReadingStrategy: NFCNDEFReaderSessionDelegate {
    
    func readerSession(_ session: NFCNDEFReaderSession, didInvalidateWithError error: any Error) {
        DispatchQueue.main.async {
            if let nfcError = error as? NFCReaderError,
                nfcError.code == .readerSessionInvalidationErrorUserCanceled {
                self.completion?(.failure(ReadingError.cancelled))
            }
            else {
                self.completion?(.failure(error))
            }
        }
    }
    
    func readerSession(_ session: NFCNDEFReaderSession, didDetectNDEFs messages: [NFCNDEFMessage]) {
        
        let card = IDCard.Builder()
            .setName("Yusuf Bera")
            .setSurname("ATAŞ")
            .setGender("Erkek")
            .setBirthDate("01.01.2021")
            .setNationality("TR")
            .setSerialNumber("1234567890")
            .setIdNumber("12344")
            .build()
        
        DispatchQueue.main.async {
            self.completion?(.success(card))
        }
        
    }
    
    
}
