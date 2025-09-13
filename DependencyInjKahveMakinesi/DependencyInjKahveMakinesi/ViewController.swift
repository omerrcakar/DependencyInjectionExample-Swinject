//
//  ViewController.swift
//  DependencyInjKahveMakinesi
//
//  Created by ÖMER  on 13.09.2025.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
       // Gerçek Kullanım
        // 1. Uygulama başlatıldığında container'ı kurarız.
        let appContainer = AppContainer()
        appContainer.setup()

        // 2. Uygulamanın ihtiyacı olan nesneyi container'dan çözeriz.
        // Artık 'KahveMakinesi'ni elle oluşturmaya gerek yok.
        print("--- Gerçek (Production) Kullanım ---")
        let makine = appContainer.container.resolve(KahveMakinesi.self)!
        makine.sutluKahveYap()
        
        
        
        // MARK: TEST
        let testContainer = AppContainer()
        testContainer.setup() // test için app container kuruldu
        // Test kodumuzdan makineyi çözümlüyoruz.
        print("\n--- Test Senaryosu ---")
        let testMakine = testContainer.testContainer.resolve(KahveMakinesi.self)!
        testMakine.sutluKahveYap()
    }


}

