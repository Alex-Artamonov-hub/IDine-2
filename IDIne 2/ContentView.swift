//
//  ContentView.swift
//  IDIne 2
//
//  Created by Alex Artamonov on 11/5/26.
//

import SwiftUI

struct ContentView: View {
    let menu = Bundle.main.decode([MenuSection].self, from: "menu.json")
    
    var body: some View {
        NavigationStack {
            List{
                ForEach(menu) { section in
                    Section(section.name) {
                        ForEach(section.items) { item in
                            ItemRow(item: item)
                        }
                    }
                        
                }
            }
            .navigationTitle("Menu")
            .listStyle(.grouped)
        }
    }
}

    
#Preview {
        ContentView()
    }

