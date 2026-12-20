//
//  SwiftUIView.swift
//  Stellar
//
//  Created by usuario on 19/02/25.
//

import SwiftUI

struct MapaMundiView: View {
    @State private var navigateToGame1 = false
    @State private var navigateToGame2 = false
    @State var game1played = false
    @State var game2played = false
    @State private var showOverlay = true
    var body: some View {
        
        
        
        ZStack {
            RadialGradient(
                gradient: Gradient(colors: [Color(hex: "#002346"), Color(hex: "#001224")]),
                center: .center,
                startRadius: 0,
                endRadius: UIScreen.main.bounds.height
            )
            .edgesIgnoringSafeArea(.all)
            Image("MapaMundi_bg")
                .resizable()
                .scaledToFill()
                .edgesIgnoringSafeArea(.all)
            VStack {
                Button(action: {
                    navigateToGame1 = true
                }) {
                    Image("Kayapo_Button")
                        .resizable()
                        .frame(width: 150, height: 150)
                    
                }
                .position(x: 350, y: 700)
                
                Button(action: {
                    navigateToGame2 = true
                }) {
                    Image("Stonehenge_Button")
                        .resizable()
                        .frame(width: 150, height: 150)
                    
                }
                .position(x: 600, y: -150)
                
            }
        }
        .fullScreenCover(isPresented: $navigateToGame1) {
            ContentView(showing: $navigateToGame1)
                .onDisappear {
                    game1played = true
                    showOverlay = game1played && game2played

                }
        }
        .fullScreenCover(isPresented: $navigateToGame2) {
            ContentView2(showing: $navigateToGame2)
                .onDisappear {
                    game2played = true
                    showOverlay = game1played && game2played
                }
        }
        
        .overlay {
            if game1played && game2played && showOverlay{
                Image("Thanks")
                    .onTapGesture {
                        showOverlay = false
                    }
                    }
            }
        }
    }


struct ContentViewGame2: View {
    var body: some View {
        Minigame2View()
    }
}


