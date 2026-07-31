//
//  ContentView.swift
//  CodeBreaker
//
//  Created by youssef abdelfatah on 31/07/2026.
//

import SwiftUI

struct CodeBreakerView: View {
    let game = CodeBreaker()
    
    var body: some View {
        VStack {
            view(for: game.masterCode)
            view(for: game.guess)
            ForEach(game.attempts.indices, id: \.self) { index in
                view(for: game.attempts[index])
            }
        }
        .padding()
    }
    
    func view(for code: Code) -> some View {
        HStack {
            ForEach(code.pegs.indices, id: \.self) { index in
                RoundedRectangle(cornerRadius: 10)
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(Color(code.pegs[index]))
            }
            MatchMarkers(matches: [.exact, .exact, .inexact, .nomatch])
        }
    }
}

enum Match {
    case nomatch
    case exact
    case inexact
}

#Preview {
    CodeBreakerView()
}
