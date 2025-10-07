//
//  ControlButtonsView.swift
//  SpaceHolder
//
//  Created by tester on 10/4/25.
//

import SwiftUI

struct ControlButtonsView: View {
    let isActive: Bool
    let accentColor: Color
    let onReset: () -> Void
    let onToggle: () -> Void
    let onSkip: () -> Void
    
    var body: some View {
        HStack(spacing: 30) {
            // Reset Button
            Button(action: onReset) {
                Image(systemName: "arrow.counterclockwise")
                    .font(.title2)
                    .foregroundColor(.white)
                    .frame(width: 60, height: 60)
                    .background(Color.gray)
                    .clipShape(Circle())
            }
            
            // Play/Pause Button
            Button(action: onToggle) {
                Image(systemName: isActive ? "pause.fill" : "play.fill")
                    .font(.title)
                    .foregroundColor(.white)
                    .frame(width: 80, height: 80)
                    .background(accentColor)
                    .clipShape(Circle())
            }
            
            // Skip Button
            Button(action: onSkip) {
                Image(systemName: "forward.fill")
                    .font(.title2)
                    .foregroundColor(.white)
                    .frame(width: 60, height: 60)
                    .background(Color.gray)
                    .clipShape(Circle())
            }
        }
        .padding(.bottom, 60)
    }
}

#Preview {
    ControlButtonsView(
        isActive: false,
        accentColor: .red,
        onReset: {},
        onToggle: {},
        onSkip: {}
    )
}
