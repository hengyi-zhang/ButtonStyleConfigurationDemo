//
//  ContentView.swift
//  ButtonStyleConfigurationDemo
//
//  Created by Zhang, Hengyi (external - Project) on 2025/12/12.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        List {
            VStack {            
                Button(action: {
                    //
                }, label: {
                    Text("Hello, world")
                })
                .buttonStyle(CustomButtonStyle())
            }
        }
    }
}

struct CustomButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        // Here always print `false` when tap the button quickly
        print("\(configuration.isPressed)")
        return Text("\(configuration.isPressed)")
    }
}

#Preview {
    ContentView()
}
