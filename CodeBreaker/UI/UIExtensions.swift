//
//  UIExtensions.swift
//  CodeBreaker
//
//  Created by youssef abdelfatah on 07/08/2026.
//

import SwiftUI

extension View {
    func flexibleSystemFont(min: CGFloat = 8, max: CGFloat = 80) -> some View {
        self
        // I want this font to be 80, but I will take as small as 0.1 of that
        .font(.system(size: max))
        .minimumScaleFactor(min / max)
    }
}

extension Animation {
    static let codeBreaker = Animation.bouncy
    static let guess = Animation.codeBreaker
    static let restart = Animation.codeBreaker
    static let selection = Animation.codeBreaker
}

extension AnyTransition {
    static let pegChooser = AnyTransition.offset(x: 0, y: 200)
    static func attempt(_ isOver: Bool) -> AnyTransition {
        AnyTransition.asymmetric(
            insertion: isOver ? .opacity : .move(edge: .top),
            removal: .move(edge: .trailing
            )
        )
    }
}

extension Color {
    static func gray(_ brightness: CGFloat) -> Color {
        return Color(hue: 148/360, saturation: 0, brightness: brightness)
    }
}
