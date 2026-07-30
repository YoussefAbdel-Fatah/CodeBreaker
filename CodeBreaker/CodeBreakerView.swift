//
//  ContentView.swift
//  CodeBreaker
//
//  Created by youssef abdelfatah on 31/07/2026.
//

import SwiftUI

struct CodeBreakerView: View {
    // State makes game be stored in the heap, and in the stack we have a reference to it, like a object of a class.
    @State var game = CodeBreaker()
    
    var body: some View {
        VStack {
            view(for: game.masterCode)
            ScrollView{
                view(for: game.guess)
                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    view(for: game.attempts[index])
                }
            }
            
            Button("Guess") {
                withAnimation {
                    game.attemptGuess()
                }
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
                    .onTapGesture(perform: {
                        if code.kind == .guess {
                            game.changeGuessPeg(at: index)
                        }
                    })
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
