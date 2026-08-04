//
//  PegView.swift
//  CodeBreaker
//
//  Created by youssef abdelfatah on 04/08/2026.
//

import SwiftUI

struct PegView: View {
    //MARK: Data In
    let peg: Peg
    
    //MARK: - Body
    
    let pegShape = Circle()
    
    var body: some View {
        pegShape
            .overlay {
                if peg == Code.missingPeg {
                    pegShape
                        .strokeBorder(Color.gray)
                }
            }
        // contentShape: added so that when the view is .clear the multitouch works
            .contentShape(pegShape)
            .aspectRatio(1, contentMode: .fit)
            .foregroundStyle(Color(peg))
    }
}

#Preview {
    PegView(peg: .blue)
}
