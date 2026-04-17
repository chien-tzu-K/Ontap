//
//  ContentView.swift
//  Ontap
//
//  Created by 孜 on 2026/4/17.
//

import SwiftUI

struct ContentView: View {
    
    let images = ["IMG_0703", "IMG_9734", "IMG_7650", "IMG_7454", "IMG_7283"]
    @State private var imageIndex = 0

    var body: some View {
        ZStack {
            
            Image(images[imageIndex])
                .resizable()
                .scaledToFill()
                .onTapGesture{
                    imageIndex = (imageIndex+1) % images.count
                }
                
               
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .ignoresSafeArea()
            .onAppear{imageIndex = Int.random(in: 0..<images.count)}
    }
    
}

#Preview {
    ContentView()
}
