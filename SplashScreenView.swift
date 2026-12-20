//
//  SplashScreenView.swift
//  Stellar
//
//  Created by usuario on 03/02/25.
//


import SwiftUI

struct SplashScreenView: View {
    @State private var isActive = false // ativa e desativa a splash
    @State private var scale: CGFloat = 0.5 //efeito zoom
    @State private var opacity: Double = 0.0 //efeito fade

    var body: some View {
        ZStack {
            if isActive { //se true, mnuda pra proxima tela
                // colocar próxima tela
                Intro_Screen()
            } else { //se nao, abre o gradient
                LinearGradient(gradient: Gradient(colors: [Color(hex: "#002346"), Color(hex: "#003F67")]), startPoint: .top, endPoint: .bottom)
                    .edgesIgnoringSafeArea(.all) //ocupa a tela inteira (inteira msm)

                Image("logo_app")
                    .resizable() //possivel redimensionar
                    .scaledToFit() //ajuste pra caber
                    .frame(width: 500, height: 500) //define tamanho
                    .scaleEffect(scale) //efeito de zoom baseado na var scale (L5)
                    .opacity(opacity) //controla o fade baseado na var opacity (L6)
                    .onAppear { //quando a view aparece,
                        withAnimation(.easeInOut(duration: 0.2)) { //transita o fade e o zoom
                            self.scale = 1.0
                            self.opacity = 1.0
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                            withAnimation(.easeInOut(duration: 0.5)) { //transicao pra proxima tela
                                self.isActive = true //muda pra proxima tela
                            }
                        }
                    }
            }
        }
    }
}


// Extensão para criar uma cor a partir de um hex string
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
