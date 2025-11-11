//
//  Revisa_o_para_a_prova_final_da_3__etapaApp.swift
//  Revisão para a prova final da 3ª etapa
//
//  Created by COTEMIG on 11/11/25.
//

import SwiftUI

@main
struct Revisa_o_para_a_prova_final_da_3__etapaApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
