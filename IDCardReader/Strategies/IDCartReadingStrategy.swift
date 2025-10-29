//
//  IDCartReadingStrategy.swift
//  IDCardReader
//
//  Created by UMUT on 28.10.2025.
//

import Foundation

protocol IDCardReadingStrategy {
    func readIDCard(completion: @escaping (Result<IDCard, Error>) -> Void)
}
