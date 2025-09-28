//
//  ContentView.swift
//  MagicPress
//
//  Created by SAJAN  on 28/09/25.
//

import SwiftUI

struct ContentView: View {
    @State private var inputText: String = ""
    @State private var lastKey: String = ""
    @State private var keyHistory: [String] = []
    @State private var showCode: Bool = false
    
    var body: some View {
        VStack(spacing: 30) {
            
            Text("🔤 KeyPress Visualizer")
                .font(.title.bold())
            
            // Big Letter Display
            if !lastKey.isEmpty {
                Text(lastKey)
                    .font(.system(size: 100, weight: .bold))
                    .transition(.scale)
                    .id(lastKey) // trigger animation each key
            } else {
                Text("Press a key...")
                    .font(.title2)
                    .foregroundColor(.gray)
            }
            
            // Toggle ASCII/Unicode
            Toggle("Show ASCII Code", isOn: $showCode)
                .padding()
            
            if showCode, let ascii = lastKey.unicodeScalars.first?.value {
                Text("ASCII: \(ascii)")
                    .font(.headline)
            }
            
            // Key history
            ScrollView(.horizontal) {
                HStack {
                    ForEach(keyHistory, id: \.self) { key in
                        Text(key)
                            .font(.title2)
                            .padding(8)
                            .background(Color.blue.opacity(0.2))
                            .cornerRadius(8)
                    }
                }
            }
            .frame(height: 60)
            
            // Hidden TextField
            TextField("Type here...", text: $inputText)
                .onChange(of: inputText) { oldValue, newValue in
                    if let last = newValue.last {
                        lastKey = String(last)
                        keyHistory.append(lastKey)
                    }
                }
                .textFieldStyle(.roundedBorder)
                .padding()
        }
        .padding()
        .animation(.spring(), value: lastKey)
    }
}

#Preview {
    ContentView()
}
