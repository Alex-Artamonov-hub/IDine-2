//
//  CheckoutView.swift
//  IDIne 2
//
//  Created by Alex Artamonov on 11/28/26.
//

import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject var order: Order
    
    let paymentTypes = ["Cash", "Credit Card", "iDine Points"]
    @State private var paymentType = "Cash"
    
    @State private var addLoyaltyDetails = false
    @State private var loyaltyNumber = ""
    
    let tipAmounts = [10,15,20,25,0]
    @State private var tipAmount = 15
    
    @State private var showingPaymentAlert = false
    
    var totalPrice: String {
        let total = Double(order.total)
        let tipValue = total / 100 * Double(tipAmount)
        return (total + tipValue).formatted(.currency(code: "USD"))
    }
    
    var body: some View {
        VStack{
            Section{
                Picker("How do you want to pay?", selection: $paymentType) {
                    ForEach(paymentTypes, id: \.self) {
                        Text($0)
                    }
                }
                
                Toggle("Add iDine loyalty card", isOn: $addLoyaltyDetails)
                
                if addLoyaltyDetails{
                    TextField("Enter you iDine ID", text: $loyaltyNumber)
                }
            }
            Section("Add a Tip?"){
                Picker("Percentage:", selection: $tipAmount){
                    ForEach(tipAmounts, id: \.self) {
                        Text("\($0)%")
                    }
                }
                .pickerStyle(.segmented)
            }
            Section("Total: \(totalPrice)"){
                Button("Confirm Order"){
                    showingPaymentAlert.toggle()
                    
                }
            }
            .navigationTitle("Payment")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Order confirmed", isPresented: $showingPaymentAlert){
                
            } message: {
                Text("Your total was \(totalPrice) - thank you")
            }
        }
    }
}
#Preview {
    CheckoutView()
        .environmentObject(Order())
}
