import SwiftUI
import SpriteKit

// MARK: - SwiftUI View
struct Minigame2View: UIViewRepresentable {
    func makeUIView(context: Context) -> SKView {
        let view = SKView()
        let scene = Minigame2Scene()
        scene.size = UIScreen.main.bounds.size
        view.presentScene(scene)
        return view
    }
    
    func updateUIView(_ uiView: SKView, context: Context) {}
}
