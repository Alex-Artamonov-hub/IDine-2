//
//  IDIne_2App.swift
//  IDIne 2
//
//  Created by Alex Artamonov on 11/5/26.
//

import SwiftUI

@main
struct IDIne_2App: App {
    @StateObject var order = Order()
    
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(order)
        }
    }
}
