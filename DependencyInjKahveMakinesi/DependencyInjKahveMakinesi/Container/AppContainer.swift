//
//  AppContainer.swift
//  DependencyInjKahveMakinesi
//
//  Created by ÖMER  on 13.09.2025.
//

import Foundation
import Swinject

// Uygulamamızın tüm bağımlılıklarını yöneten merkezi bir Container sınıfı
// Bu setup() metodu, uygulamamızın başlangıcında bir kere çağrılacak ve tüm bağımlılıkları Swinject'in konteynerine kaydedecektir.

class AppContainer {
    
    let container = Container()
    let testContainer = Container()
    
    func setup() {
        
        // Isitici'yi kaydediyoruz. Birisi Isitici istediğinde, bir SuIsiticisi döndürür
        container.register(Isitici.self) { _ in
            return SuIsiticisi()
        }
        
        // SutKopurtucu'yu kaydediyoruz.
        container.register(SutKopurtucu.self) { _ in
            return ElektrikliKopurtucu()
        }
        
        // KahveMakinesi'ni kaydediyoruz.
        container.register(KahveMakinesi.self){ resolver in
            let makine = KahveMakinesi(isitici: resolver.resolve(Isitici.self)!)
            // Property Injection'ı burada gerçekleştiriyoruz.
            makine.sutKopurtucu = resolver.resolve(SutKopurtucu.self)
            
            return makine
        }
        
        // MARK: TEST
        // Bağımlılıkları test versiyonlarıyla kaydediyoruz.
        testContainer.register(Isitici.self) { _ in
            return MockIsitici()
        }

        testContainer.register(SutKopurtucu.self) { _ in
            return MockSutKopurtucu()
        }

        testContainer.register(KahveMakinesi.self) { resolver in
            let makine = KahveMakinesi(isitici: resolver.resolve(Isitici.self)!)
            makine.sutKopurtucu = resolver.resolve(SutKopurtucu.self)
            return makine
        }
        
    }
    
}
// Bu setup() metodu, uygulamamızın başlangıcında bir kere çağrılacak ve tüm bağımlılıkları Swinject'in konteynerine kaydedecektir.

/*
 Gördüğün gibi, KahveMakinesi sınıfının içine dokunmadan, sadece konteynerdeki kayıtları değiştirerek farklı bağımlılıkları enjekte edebildik. Bu, bir testte gerçek bir web servisinin çağrılmasını engellemek veya bir veritabanı bağlantısı kurmak zorunda kalmamak için harika bir yaklaşımdır.
 */
