//
//  ColorsKeyboard.swift
//  CodeBreaker
//
//  Created by youssef abdelfatah on 04/08/2026.
//

import SwiftUI

struct ColorsKeyboardView: View {
    
    // MARK: Data In
    let pegs: [Peg]
    
    // MARK: Data Out Function
    let onChoose: (Peg) -> Void?
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            ForEach(pegs, id: \.self) { peg in
                Button {
                    onChoose(peg)
                } label: {
                    PegView(peg: peg)
                }
            }
        }
    }
}
