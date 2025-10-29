
# 🪪 Kimlik Kartı Okuyucu - Design Patterns

> iOS projesi - NFC/Kamera ile kimlik kartı okuma
> 
> **SOLID prensipleri ve Design Pattern'ler showcase projesi**

---

## 📋 İçindekiler

- [Proje Yapısı](#-proje-yapısı)
- [Design Pattern'ler](#-design-patternler)
  - [Strategy Pattern](#1-strategy-pattern)
  - [Factory Pattern](#2-factory-pattern)
  - [Builder Pattern](#3-builder-pattern)
  - [Singleton Pattern](#4-singleton-pattern)
- [SOLID Prensipleri](#-solid-prensipleri)

---

## 📁 Proje Yapısı
```
IDCardReader/
├── Entities/
│   └── IDCard.swift                    # Builder Pattern
├── Strategies/
│   ├── IDCardReadingStrategy.swift     # Strategy Pattern (Protocol)
│   ├── NFCReadingStrategy.swift        # Concrete Strategy
│   └── CameraReadingStrategy.swift     # Concrete Strategy
├── Factories/
│   └── ReaderFactory.swift             # Factory Pattern
├── Managers/
│   └── NFCSessionManager.swift         # Singleton Pattern
└── Modules/
    ├── MainMenu/                       # Ekran 1
    ├── CardReader/                     # Ekran 2
    └── CardResult/                     # Ekran 3
```

---

## 🎨 Design Pattern'ler

### 1. Strategy Pattern

**Kullanım:** Okuma yöntemlerini değiştirilebilir yapmak
```swift
// Protocol
protocol IDCardReadingStrategy {
    func readCard(completion: @escaping (Result<IDCard, Error>) -> Void)
}

// Concrete Strategies
class NFCReadingStrategy: IDCardReadingStrategy { }
class CameraReadingStrategy: IDCardReadingStrategy { }
```

**Akış:**
```
CardReaderVC → Strategy → readCard() → Result
              ↑
        (Runtime seçim)
```

---

### 2. Factory Pattern

**Kullanım:** Strategy nesnelerini oluşturmak
```swift
class ReaderFactory {
    enum ReaderType { case nfc, camera }
    
    static func createReader(type: ReaderType) -> IDCardReadingStrategy {
        switch type {
        case .nfc: return NFCReadingStrategy()
        case .camera: return CameraReadingStrategy()
        }
    }
}
```

**Kullanım:**
```swift
let strategy = ReaderFactory.createReader(type: .nfc)
strategy.readCard { result in }
```

---

### 3. Builder Pattern

**Kullanım:** IDCard nesnesi oluşturma
```swift
struct IDCard {
    let name: String?
    let surname: String?
    // ...
    
    class Builder {
        func setName(_ name: String) -> Builder { }
        func setSurname(_ surname: String) -> Builder { }
        func build() -> IDCard { }
    }
}
```

**Kullanım:**
```swift
let card = IDCard.Builder()
    .setName("Ali")
    .setSurname("Yılmaz")
    .setIdNumber("12345678901")
    .build()
```

---

### 4. Singleton Pattern

**Kullanım:** NFC Session yönetimi (tek instance)
```swift
class NFCSessionManager {
    static let shared = NFCSessionManager()
    private init() { }
    
    func startSession() { }
    func invalidateSession() { }
    func isNFCAvailable() -> Bool { }
}
```

**Kullanım:**
```swift
NFCSessionManager.shared.startSession()
```

## 🎯 Pattern'lerin Birlikte Çalışması
```mermaid
graph TD
    A[MainMenuVC] -->|Seçim| B[CardReaderVC]
    B -->|Factory| C[ReaderFactory]
    C -->|Strategy| D{createReader}
    D -->|.nfc| E[NFCStrategy]
    D -->|.camera| F[CameraStrategy]
    E -->|Builder| G[IDCard.Builder]
    F -->|Builder| G
    G -->|build| H[IDCard]
    H --> I[CardResultVC]
    E -.Singleton.-> J[NFCSessionManager]
```

**Akış:**
1. **Factory** → Hangi **Strategy** kullanılacak?
2. **Strategy** → Okuma işlemi yap
3. **Builder** → IDCard nesnesini oluştur
4. **Singleton** → NFC session'ı yönet (sadece NFC için)

---

## 📱 Ekran Akışı
```
┌─────────────┐
│  MainMenu   │ → NFC/Kamera seçimi
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ CardReader  │ → Factory + Strategy (okuma)
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ CardResult  │ → Sonuçları göster
└─────────────┘
```

---

## 💡 Öğrenilen Kavramlar

### Design Patterns
- ✅ Strategy Pattern (Runtime algoritma değişimi)
- ✅ Factory Pattern (Nesne oluşturma soyutlama)
- ✅ Builder Pattern (Karmaşık nesne oluşturma)
- ✅ Singleton Pattern (Tek instance garantisi)

### iOS Specific
- ✅ Protocol-Oriented Programming
- ✅ Grand Central Dispatch (GCD)
- ✅ Core NFC Framework
- ✅ Vision Framework (OCR)

### SOLID Principles
- ✅ Tüm 5 prensip uygulandı
- ✅ Testable ve maintainable kod
- ✅ Loose coupling, high cohesion

---

## 🔗 Platform Karşılaştırması

| Pattern | iOS | Android | Flutter |
|---------|-----|---------|---------|
| **Strategy** | Protocol | Interface | Abstract Class |
| **Factory** | Static Method | Static Method | Factory Constructor |
| **Builder** | Nested Class | Static Nested | Named Parameters |
| **Singleton** | `static let` | `companion object` | Factory Constructor |

**Mantık aynı, sadece syntax farklı!**

---

## 📝 Notlar

> Bu proje, design pattern'leri öğrenmek için tasarlanmıştır.
> 
> Gerçek NFC ve OCR implementasyonları basitleştirilmiştir.
> 
> Asıl amaç: **Mimari ve design pattern'leri göstermek**
