import SwiftUI

struct ContentView: View {
    @State private var cardNumber = ""
    @State private var expiryDate = ""
    @State private var cvv = ""
    @State private var cardName = ""
    
    var body: some View {
        ZStack {
            Color(red: 18/255, green: 18/255, blue: 20/255)
                .ignoresSafeArea()
            
            VStack {
                Spacer(minLength: 250)
                RoundedRectangle(cornerRadius: 32)
                    .fill(Color(red: 210/225, green: 210/225, blue: 207/225))
                    .frame(maxHeight: .infinity)
                    .ignoresSafeArea(edges: .bottom)
            }
            
            VStack(alignment: .leading, spacing: 24) {
                Image("card")
                    .resizable()
                    .scaledToFit()
                    .offset(y:10)
                
                VStack(alignment: .leading, spacing: 14) {
                    Text("Card Number")
                    TextField("Card Number", text: $cardNumber)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                        .keyboardType(.numberPad)
                        .padding(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color(.black), lineWidth: 0.5)
                        )
                    
                    HStack(spacing: 24) {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Expiry Date")
                            TextField("MM/YY", text: $expiryDate)
                                .textInputAutocapitalization(.never)
                                .disableAutocorrection(true)
                                .keyboardType(.numberPad)
                                .padding(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color(.black), lineWidth: 0.5)
                                )
                        }
                        VStack(alignment: .leading, spacing: 14) {
                            Text("CVV")
                            TextField("CVV", text: $cvv)
                                .textInputAutocapitalization(.never)
                                .disableAutocorrection(true)
                                .keyboardType(.numberPad)
                                .padding(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color(.black), lineWidth: 0.5)
                                )
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Name on Card")
                        TextField("Name on Card", text: $cardName)
                            .textInputAutocapitalization(.never)
                            .disableAutocorrection(true)
                            .padding(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color(.black), lineWidth: 0.5)
                            )
                    }
                    
                    Button(action: {}) {
                        Text("Add Card")
                            .padding(.vertical, 27)
                            .frame(maxWidth: .infinity)
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.white)
                    .background(Color(red: 73/255, green: 84/255, blue: 242/255))
                    .cornerRadius(32)
                    .padding(.top, 80)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 24)
            
            // ヘッダーを最前面に配置し、左上に固定
            HStack {
                Button(action: {}) {
                    Image(systemName: "arrow.left")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(10)
                        .background(.black.opacity(0.25))
                }
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
    }
}

#Preview {
    ContentView()
}
