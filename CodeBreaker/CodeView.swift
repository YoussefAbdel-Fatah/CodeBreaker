////
////  CodeView.swift
////  CodeBreaker
////
////  Created by youssef abdelfatah on 04/08/2026.
////
//
//import SwiftUI
//
//struct CodeView: View {
//    //MARK: Data In
////    let pegs: [Peg]
////    let matches: [Match]
////    let onPress: () -> Void
////    
////    //MARK: - Body
////    var body: some View {
////        HStack {
////            ForEach(pegs.indices, id: \.self) { index in
////                PegView(peg: pegs[index])
////                    .onTapGesture(perform: {
////                        if code.kind == .guess {
////                            game.changeGuessPeg(at: index)
////                            onPress
////                        }
////                    })
////            }
////            MatchMarkers(matches: matches)
////                .overlay {
////                    if code.kind == .guess {
////                        guessButton
////                    }
////                }
////        }
////    }
//}
//
//#Preview {
//    CodeView()
//}
