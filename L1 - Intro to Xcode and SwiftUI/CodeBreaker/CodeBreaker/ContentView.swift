//
//  ContentView.swift
//  CodeBreaker
//
//  Created by Adrian on 11/30/26.
//

import SwiftUI



struct ContentView: View {
    var body: some View {
        VStack {
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, world!")
            }
            .padding()
            .border(.gray)
            
            VStack(alignment: .leading, spacing: 10, content: views)
                .border(.gray)
                .padding()
            
            VStack(content: viewsDefault)
                .frame(width: 100, height: 100)
                .border(.gray)
            
            VStack(content: viewsDefault)
                .foregroundStyle(.red)
                .frame(width: 100, height: 100)
                .border(.gray)
            
            VStack(content: views)
                .foregroundStyle(.red)
                .border(.gray)
            
            HStack {
                VStack(content: viewsDefault)
                    .foregroundStyle(.red)
                    .frame(width: 100, height: 100)
                    .border(.gray)
                
                VStack(content: views)
                    .foregroundStyle(.red)
                    .border(.gray)
                
                VStack(content: circleView)
                    .foregroundStyle(.red)
                    .border(.gray)
            }
            .border(.green)
            
            ZStack {
                circleView()
                    .frame(width: 200, height: 200)
                    .foregroundStyle(.red)
                circleView()
                    .frame(width: 150, height: 150)
                    .foregroundStyle(.blue)
                circleView()
                    .frame(width: 100, height: 100)
                    .foregroundStyle(.green)
                circleView()
                    .frame(width: 50, height: 50)
                    .foregroundStyle(.purple)
            }
        }
        .border(.purple)
    }
    
    @ViewBuilder
    func viewsDefault() -> some View {
        Text("Blue Circle")
        Circle()
    }
    
    @ViewBuilder
    func views() -> some View {
        Text("Blue Circle")
        Circle()
            .frame(width: 25, height: 25)
            .foregroundStyle(.blue)
    }
    
    @ViewBuilder
    func circleView() -> some View {
        Circle()
    }
}

#Preview {
    ContentView()
}
