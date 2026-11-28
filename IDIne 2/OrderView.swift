//
//  OrderView.swift
//  IDIne 2
//
//  Created by Alex Artamonov on 11/28/26.
//

import SwiftUI

struct OrderView: View {
    @EnvironmentObject var order: Order
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(order.items) { item in
                        HStack{
                            Text(item.name)
                            Spacer()
                            Text("$\(item.price)")
                            
                        }
                    }
                }
                
                Section{
                    NavigationLink("Place Order") {
                        Text("Check out")
                    }
                }
            }
            
            
        }
    }
}

#Preview {
    OrderView()
}
