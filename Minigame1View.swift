//
//  SwiftUIView.swift
//  Stellar
//
//  Created by usuario on 20/02/25.
//
import SwiftUI
import SpriteKit

struct Minigame1View: UIViewRepresentable {
    func makeUIView(context: Context) -> SKView {
        let view = SKView()
        let scene = GameScene()
        scene.size = UIScreen.main.bounds.size
        view.presentScene(scene)
        return view
    }
    
    func updateUIView(_ uiView: SKView, context: Context) {}
}
