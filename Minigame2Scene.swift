//
//  File.swift
//  hdsahiuadshiuad1
//
//  Created by usuario on 13/02/25.
//

import SpriteKit
import SwiftUI

// MARK: - Minigame2Scene (SpriteKit Scene)
class Minigame2Scene: SKScene {
    
    
    private var howToPlayOverlay: SKSpriteNode!
    private var isShowingInstructions = true
    private var outerCircle: SKSpriteNode!
    private var isDraggingOuter = false
    private var hasWon = false
    private var initialRotation: CGFloat = 0.0
    private var endOverlay: SKSpriteNode!
    var showing: Binding<Bool> = .constant(false)
    
    
    override func didMove(to view: SKView) {
        // Configurar a cena
        self.scaleMode = .fill
        self.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        
        
        let background = SKSpriteNode(imageNamed: "bg_mg2")
        background.position = .zero
        background.size = self.size
        background.zPosition = -1
        addChild(background)
                
        
        outerCircle = SKSpriteNode(imageNamed: "circulo_externo")
        outerCircle.position = .zero
        outerCircle.zPosition = 1
        addChild(outerCircle)
        
        howToPlayOverlay = SKSpriteNode(imageNamed: "HowToPlayStonehenge")
        howToPlayOverlay.position = .zero
        howToPlayOverlay.size = CGSize(width: self.size.width * 0.8, height: self.size.height * 0.8)
        howToPlayOverlay.zPosition = 5
        addChild(howToPlayOverlay)
        
    }
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        
        if outerCircle.contains(location) {
            isDraggingOuter = true
        }
        if hasWon {
            backToWorld()
        }
        if isShowingInstructions {
            if howToPlayOverlay.contains(location) {
                howToPlayOverlay.removeFromParent()
                isShowingInstructions = false
            }
            return
        }
    }
    
    
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first, isDraggingOuter else { return }
        let previousLocation = touch.previousLocation(in: self)
        let currentLocation = touch.location(in: self)
        let deltaAngle = atan2(currentLocation.y, currentLocation.x) - atan2(previousLocation.y, previousLocation.x)
        
        if isDraggingOuter {
            outerCircle.zRotation += deltaAngle
        }
    }
        
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        isDraggingOuter = false
        checkWinCondition()
        }
        
    private func checkWinCondition() {
        let targetRotation: CGFloat = .pi / 2
        let tolerance: CGFloat = 0.1
        
        if abs(outerCircle.zRotation - targetRotation) .truncatingRemainder(dividingBy: .pi * 2) < tolerance && !hasWon {
            hasWon = true
            outerCircle.zRotation = targetRotation
            showEndScreen()
        }
    }
    private func showEndScreen() {
            endOverlay = SKSpriteNode(imageNamed: "Fim_Stonehenge")
            endOverlay.position = .zero
            endOverlay.size = CGSize(width: self.size.width * 0.8, height: self.size.height * 0.8)
            endOverlay.zPosition = 7
            endOverlay.name = "end overlay"
            addChild(endOverlay)
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 900.0) {
                self.view?.window?.rootViewController?.dismiss(animated: true, completion: nil)
            }
        }
    private func backToWorld() {
        showing.wrappedValue = false
        }
}

struct SpriteViewContainer2: UIViewRepresentable {
    @Binding var showing: Bool
    func makeUIView(context: Context) -> SKView {
        let view = SKView()
        let scene = Minigame2Scene()
        scene.showing = $showing
        scene.size = UIScreen.main.bounds.size
        view.presentScene(scene)
        return view
    }
    
    func updateUIView(_ uiView: SKView, context: Context) {}
}

// MARK: - ContentView (SwiftUI)
struct ContentView2: View {
    @Binding var showing: Bool
    var body: some View {
        SpriteViewContainer2(showing: $showing)
            .ignoresSafeArea()
    }
}
