//
//  Intro.swift
//  Stellar
//
//  Created by usuario on 03/02/25.
//


import SwiftUI
import SpriteKit

struct Intro_Screen: View {
    @State private var displayedText: String = ""
    @State private var currentIndex: Int = 0
    @State private var currentTextIndex: Int = 0
    @State private var navigateToMapaMundi = false
    @State private var animationTrigger = false
    
    let fullTexts: [String] = [
        "Since the dawn of time, humanity has looked up to the sky, seeking answers in the stars. The movement of celestial bodies has guided civilizations, influenced myths, and shaped cultures throughout history.",
        "From the Mayan calendars to the constellations of Polynesian navigators, from the sacred architecture of Egypt to the indigenous traditions that read the sky like an open book... each culture sees the stars in a unique way.",
        "After all, astronomy is much more than just telescopes and equations. Do we truly know all the ways in which the peoples of the world perceive the cosmos?"
    ]
    
    let timer = Timer.publish(every: 0.033, on: .main, in: .common).autoconnect()

    var body: some View {
        
        ZStack {
            // Gradiente radial de fundo
            RadialGradient(
                gradient: Gradient(colors: [Color(hex: "#002346"), Color(hex: "#001224")]),
                center: .center,
                startRadius: 0,
                endRadius: UIScreen.main.bounds.height
            )
            .edgesIgnoringSafeArea(.all)
            
            VStack {
                Spacer()
                // Box de texto
                Image("earth")
                
                Image("dialogue_box")
                    .resizable()
                    .scaledToFit()
                    .frame(width: UIScreen.main.bounds.width * 0.8)
                    .overlay(
                        VStack {
                            Spacer()
                            
                            // Texto sobreposto ao dialogue_box
                            Text(displayedText)
                                .font(.custom("Copperplate", size: 30))
                                .bold()
                                .foregroundColor(.black)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 40)
                                .frame(maxWidth: UIScreen.main.bounds.width * 0.66, maxHeight: UIScreen.main.bounds.height * 0.2)
                                .onReceive(timer) { _ in
                                    if currentIndex < fullTexts[currentTextIndex].count {
                                        let index = fullTexts[currentTextIndex].index(fullTexts[currentTextIndex].startIndex, offsetBy: currentIndex)
                                        displayedText.append(fullTexts[currentTextIndex][index])
                                        currentIndex += 1
                                    }
                                }
                            Spacer()
                        }
                    )
                    .cornerRadius(20)
                    .padding(.bottom, 20)
            }
            VStack {
                HStack {
                    Spacer()
                    Button(action: {
                        advanceText()
                    }) {
                        Image("button_skip")
                            .resizable()
                            .frame(width: 100, height: 100)
                    }
                    .padding(30)
                }
                Spacer()
            }
        }
                .fullScreenCover(isPresented: $navigateToMapaMundi) {
                    MapaMundiView()
                        .opacity(animationTrigger ? 1 : 0)
                }
                .onAppear {
                    animationTrigger = true
                }
                    
            }
        
    
        private func advanceText() {
            if currentTextIndex < fullTexts.count - 1 {
                currentTextIndex += 1
                displayedText = ""
                currentIndex = 0
            } else {
                navigateToMapaMundi = true
            }
        }
    

        
    }

