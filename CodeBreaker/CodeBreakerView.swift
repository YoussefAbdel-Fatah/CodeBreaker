//
//  ContentView.swift
//  CodeBreaker
//
//  Created by youssef abdelfatah on 31/07/2026.
//

import SwiftUI

struct CodeBreakerView: View {
    
    // MARK: Data Owned by ME
    // State makes game be stored in the heap, and in the stack we have a reference to it, like a object of a class.
    @State private var game = CodeBreaker(pegChoices: [.brown, .yellow, .orange, .black, .green])
    @State private var selection = 0
    
    // MARK: - Body
    var body: some View {
        VStack {
            view(for: game.masterCode)
            ScrollView{
                view(for: game.guess)
                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    view(for: game.attempts[index])
                }
                
            }
            colorsKeybaord
            
        }
        .padding()
    }
    
    var colorsKeybaord: some View {
        HStack {
            ForEach(game.pegChoices, id: \.self) { peg in
                Button {
                    game.setGuessPeg(peg, at: selection)
                    selection = (selection + 1) % game.masterCode.pegs.count
                } label: {
                    PegView(peg: peg)
                }
            }
        }
    }
    
    var guessButton: some View {
        Button("Guess") {
            withAnimation {
                game.attemptGuess()
            }
        }
        // I want this font to be 80, but I will take as small as 0.1 of that
        .font(.system(size: GuessButton.maximumFontSize))
        .minimumScaleFactor(GuessButton.scaleFactor)
        .lineLimit(1)
    }
    
    func view(for code: Code) -> some View {
        HStack {
            ForEach(code.pegs.indices, id: \.self) { index in
                PegView(peg: code.pegs[index])
                    .padding(Selection.border)
                    .background {
                        if selection == index && code.kind == .guess {
                            RoundedRectangle(cornerRadius: Selection.border)
                                .foregroundStyle(Selection.color)
                        }
                    }
                    .onTapGesture(perform: {
                        
                        withAnimation {
                            if code.kind == .guess {
                                selection = index
                            }
                        }
                    })
            }
            MatchMarkers(matches: code.matches)
                .overlay {
                    if code.kind == .guess {
                        guessButton
                    }
                }
        }
    }
    
    struct GuessButton {
        static let minimumFontSize: CGFloat = 8
        static let maximumFontSize: CGFloat = 80
        static let scaleFactor = minimumFontSize / maximumFontSize
    }
    
    struct Selection {
        static let border: CGFloat = 5
        static let cornerRadius: CGFloat = 10
        static let color: Color = Color.gray(0.85)
        static let shape = RoundedRectangle(cornerRadius: cornerRadius)
    }
}

extension Color {
    static func gray(_ brightness: CGFloat) -> Color {
        return Color(hue: 148/360, saturation: 0, brightness: brightness)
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
