//
//  File.swift
//  hdsahiuadshiuad1
//
//  Created by usuario on 13/02/25.
//

import SwiftUI
import SpriteKit

// MARK: - GameScene (SpriteKit Scene)
class GameScene: SKScene {
    private var moon: SKSpriteNode!
        private var moonTextures: [SKTexture] = [
            SKTexture(imageNamed: "LCheia"),
            SKTexture(imageNamed: "LMinguante"),
            SKTexture(imageNamed: "LNova"),
            SKTexture(imageNamed: "LCrescente")
        ]
    
    
    private var currentMoonPhase = 0
    private var howToPlayOverlay: SKSpriteNode!
    private var isShowingInstructions = true
    private var fishCount = 12
    private var endOverlay: SKSpriteNode!
    var caughtFish = [String: Int]()
    var showing: Binding<Bool> = .constant(false)
    override func didMove(to view: SKView) {
        // Configurar a cena
        self.scaleMode = .resizeFill
        self.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        
        // Adicionar Background
        let background = SKSpriteNode(imageNamed: "bg_mg1")
        background.position = .zero
        background.size = self.size 
        background.zPosition = -1
        
        let frontground = SKSpriteNode(imageNamed: "fg_mg1")
        frontground.position = .zero
        frontground.size = self.size
        frontground.zPosition = 4
        
        
        addChild(background)
        addChild(frontground)
        
        howToPlayOverlay = SKSpriteNode(imageNamed: "HowToPlayKayapo")
        howToPlayOverlay.position = .zero
        howToPlayOverlay.size = CGSize(width: self.size.width * 0.8, height: self.size.height * 0.8)
        howToPlayOverlay.zPosition = 5
        addChild(howToPlayOverlay)
        
        moon = SKSpriteNode(texture: moonTextures[0])
                moon.position = CGPoint(x: 0, y: self.size.height / 2 - 120)
                moon.position = CGPoint(x: self.size.width / 2 - 150, y: self.size.height / 2 - 150)
                moon.zPosition = 1
                addChild(moon)
                
                // Iniciar animação da Lua
            let moonAnimation = SKAction.repeatForever(
                    SKAction.sequence([
                        SKAction.run {
                            self.currentMoonPhase = 0
                            self.moon.texture = self.moonTextures[0]
                        },
                        SKAction.wait(forDuration: 5.0),
                        SKAction.run {
                            self.currentMoonPhase = 1
                            self.moon.texture = self.moonTextures[1]
                        },
                        SKAction.wait(forDuration: 5.0),
                        SKAction.run {
                            self.currentMoonPhase = 2
                            self.moon.texture = self.moonTextures[2]
                        },
                        SKAction.wait(forDuration: 5.0),
                        SKAction.run {
                            self.currentMoonPhase = 3
                            self.moon.texture = self.moonTextures[3]
                        },
                        SKAction.wait(forDuration: 5.0)
                    ])
                )
                moon.run(moonAnimation)
        
            let fishTypes = ["Tucunaré", "Pacu", "Pirarucu", "Dourado"]
                for i in 0..<4 {
                    for _ in 0..<3 {
                        let fish = SKSpriteNode(imageNamed: fishTypes[i])
                        let yPosition = CGFloat.random(in: -self.size.height / 2 ... -self.size.height / 5)
                        fish.position = CGPoint(x: -self.size.width / 2, y: yPosition)
                        fish.zPosition = 2
                        fish.name = fishTypes[i]
                        addChild(fish)
                        
                        let moveAction = SKAction.moveTo(x: self.size.width / 2, duration: Double.random(in: 6...15))
                        let resetAction = SKAction.moveTo(x: -self.size.width / 2, duration: 0)
                        let sequence = SKAction.repeatForever(SKAction.sequence([moveAction, resetAction]))
                        fish.run(sequence)
                    }
                }
    }
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
            guard let touch = touches.first else { return }
            let location = touch.location(in: self)
            
            if isShowingInstructions {
                if howToPlayOverlay.contains(location) {
                    howToPlayOverlay.removeFromParent()
                    isShowingInstructions = false
                }
                return
            }
//        }
//    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
            let moonPhases = ["Tucunaré", "Pacu", "Pirarucu", "Dourado"]
            
            for touch in touches {
                let location = touch.location(in: self)
                let nodesAtPoint = nodes(at: location)
                
                for node in nodesAtPoint {
                    if node.name == "end overlay" {
                        backToWorld()
                        return
                    }
                    if let fishName = node.name, fishName == moonPhases[currentMoonPhase] {
                        let moveUp = SKAction.moveBy(x: 0, y: 40, duration: 0.1)
                        let fadeOut = SKAction.fadeOut(withDuration: 0.2)
                        let remove = SKAction.removeFromParent()
                        let sequence = SKAction.sequence([moveUp, fadeOut, remove])
                        
                        fishCaught()
                        node.run(sequence)
                        
                    }
                }
            }
        }
    func fishCaught() {
            fishCount -= 1
            if fishCount == 0 {
                showEndScreen()
            }
        }
    private func showEndScreen() {
            endOverlay = SKSpriteNode(imageNamed: "Fim_Kayapo")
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



// MARK: - SwiftUI View
struct SpriteViewContainer: UIViewRepresentable {
    @Binding var showing: Bool
    func makeUIView(context: Context) -> SKView {
        let view = SKView()
        let scene = GameScene()
        scene.showing = $showing
        scene.size = UIScreen.main.bounds.size
        view.presentScene(scene)
        return view
    }
    
    func updateUIView(_ uiView: SKView, context: Context) {}
}

// MARK: - ContentView (SwiftUI)
struct ContentView: View {
    @Binding var showing: Bool
    var body: some View {
        SpriteViewContainer(showing: $showing)
            .ignoresSafeArea()
    }
}
