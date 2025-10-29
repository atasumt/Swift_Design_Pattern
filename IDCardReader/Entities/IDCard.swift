//
//  IDCart.swift
//  IDCardReader
//
//  Created by UMUT on 28.10.2025.
//

struct IDCard {
    let name: String?
    let surname: String?
    let gender: String?
    let birthDate: String?
    let nationality: String?
    let serialNumber: String?
    let idNumber: String?
    
    
    class Builder {
        var name: String?
        var surname: String?
        var gender: String?
        var birthDate: String?
        var nationality: String?
        var serialNumber: String?
        var idNumber: String?
        
        func setName(_ name: String) -> Builder {
            self.name = name
            return self
        }
        
        func setSurname(_ surname: String) -> Builder {
            self.surname = surname
            return self
        }
        
        func setGender(_ gender: String) -> Builder {
            self.gender = gender
            return self
        }
        
        func setBirthDate(_ birthDate: String) -> Builder {
            self.birthDate = birthDate
            return self
        }
        
        func setNationality(_ nationality: String) -> Builder {
            self.nationality = nationality
            return self
        }
        
        func setSerialNumber(_ serialNumber: String) -> Builder {
            self.serialNumber = serialNumber
            return self
        }
        
        func setIdNumber(_ idNumber: String) -> Builder {
            self.idNumber = idNumber
            return self
        }
        
        func build() -> IDCard {
            return IDCard(
                name: name,
                surname: surname,
                gender: gender,
                birthDate: birthDate,
                nationality: nationality,
                serialNumber: serialNumber,
                idNumber: idNumber
            )
        }
    }
}
