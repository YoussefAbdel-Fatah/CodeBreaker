//
//  MatchMarkers.swift
//  CodeBreaker
//
//  Created by youssef abdelfatah on 31/07/2026.
//

import SwiftUI

struct MatchMarkers: View {
    //MARK: Data In
    let matches: [Match]
    
    //MARK: - Body
    
    var body: some View {
        HStack {
            VStack {
                matchMarker(peg: 0)
                matchMarker(peg: 1)
            }
            VStack {
                matchMarker(peg: 2)
                matchMarker(peg: 3)
            }
        }
    }
    
    func matchMarker(peg: Int) -> some View {
        let exactCount: Int = matches.filter { $0 == .exact }.count
        let foundCount: Int = matches.filter { $0 != .nomatch }.count
        
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2)
            .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    MatchMarkers(matches: [.exact, .inexact, .nomatch, .exact])
}
