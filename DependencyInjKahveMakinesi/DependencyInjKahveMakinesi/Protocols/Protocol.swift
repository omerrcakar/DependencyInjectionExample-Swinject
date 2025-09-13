//
//  Protocol.swift
//  DependencyInjKahveMakinesi
//
//  Created by ÖMER  on 13.09.2025.
//

import Foundation

// MARK: - Protokoller
protocol Isitici {
    func isit()
}

protocol SutKopurtucu {
    func kopurt()
}


// MARK: - Gerçek (Production) Sınıflar
class SuIsiticisi : Isitici {
    func isit() {
        print("Gerçek ısıtıcı: Su kaynatılıyor.")
    }
}

class ElektrikliKopurtucu : SutKopurtucu {
    func kopurt() {
        print("Gerçek köpürtücü: Süt köpürtülüyor.")
    }
}



// MARK: TEST
// MARK: - Sahte (Mock) Sınıflar
class MockIsitici: Isitici {
    func isit() {
        print("Test ısıtıcısı: Hiçbir şey yapmıyorum, sadece varım.")
    }
}

class MockSutKopurtucu: SutKopurtucu {
    func kopurt() {
        print("Test köpürtücüsü: Süt köpürtülmüyormuş gibi davranıyorum.")
    }
}






// MARK: - Sınıflarımız
class KahveMakinesi {
    // Constructor Injection için zorunlu bağımlılık
    private let isitici: Isitici
    
    // Property Injection için isteğe bağlı bağımlılık
    var sutKopurtucu: SutKopurtucu?
    
    
    init(isitici: Isitici) {
        self.isitici = isitici
        print("Kahve Makinesi Başlatılıyor")
    }
    
    func kahveYap(){
        isitici.isit()
        print("Kahve demleniyor.")
    }
    
    func sutluKahveYap(){
        print("Sütlü kahve hazırlanıyor...")
        kahveYap()
        if let sutKopurtucu = sutKopurtucu {
            sutKopurtucu.kopurt()
        }else{
            print("Süt köpürtücü çalışmadı. Normal kahve yapılıyor")
        }
    }
}
