//
//  ContentView.swift
//  CodeBreaker
//
//  Created by youssef abdelfatah on 31/07/2026.
//

import SwiftUI

struct CodeBreakerView: View {
    // State makes game be stored in the heap, and in the stack we have a reference to it, like a object of a class.
    @State var game = CodeBreaker(pegChoices: [.brown, .yellow, .orange, .black])
    
    var body: some View {
        VStack {
            view(for: game.masterCode)
            ScrollView{
                view(for: game.guess)
                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    view(for: game.attempts[index])
                }
            }
            
            
        }
        .padding()
    }
    
    
    var guessButton: some View {
        Button("Guess") {
            withAnimation {
                game.attemptGuess()
            }
        }
        // I want this font to be 80, but I will take as small as 0.1 of that
        .font(.system(size: 80))
        .minimumScaleFactor(0.1)
        .lineLimit(1)
    }
    
    func view(for code: Code) -> some View {
        HStack {
            ForEach(code.pegs.indices, id: \.self) { index in
                RoundedRectangle(cornerRadius: 10)
                    .overlay {
                        if code.pegs[index] == Code.missing {
                            RoundedRectangle(cornerRadius: 10)
                                .strokeBorder(Color.gray)
                        }
                    }
                // contentShape: added so that when the view is .clear the multitouch works
                    .contentShape(Rectangle())
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(Color(code.pegs[index]))
                    .onTapGesture(perform: {
                        if code.kind == .guess {
                            game.changeGuessPeg(at: index)
                        }
                    })
            }
            MatchMarkers(matches: code.matches)
                .overlay {
                    if code.kind == .guess {
                        guessButton
                    }
                }
//            if code.kind == .master {
//                Rectangle()
//                    .aspectRatio(1, contentMode: .fit)
//                    .foregroundColor(.clear)
//            } else if code.kind == .guess {
//                guessButton
//                    .aspectRatio(1, contentMode: .fit)
//                    
//            } else {
//                MatchMarkers(matches: code.matches)
//            }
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
