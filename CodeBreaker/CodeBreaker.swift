//
//  CodeBreaker.swift
//  CodeBreaker
//
//  Created by youssef abdelfatah on 31/07/2026.
//

import Foundation
import SwiftUI

typealias Peg = Color

struct CodeBreaker {
    var masterCode: Code = Code(kind: .master)
    var guess: Code = Code(kind: .guess)
    var attempts: [Code] = []
    let pegChoices: [Peg] = [.blue, .red, .green, .yellow]
}

// 4 colors (pegs)
struct Code {
    var kind: Kind
    var pegs: [Peg] = [.green, .red, .red, .yellow]
    
    enum Kind {
        case master
        case guess
        case attempt
        case unknown
    }
}
