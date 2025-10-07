//
//  TimerView.swift
//  SpaceHolder
//
//  Created by tester on 10/2/25.
//

import SwiftUI

struct TimerView: View {
    let timeString: String
    let progress: CGFloat
    let color: Color
    
    var body: some View {
        ZStack {
            // Background circle
            Circle()
                .stroke(color.opacity(0.2), lineWidth: 20)
                .frame(width: 280, height: 280)
            
            // Progress circle
            Circle()
                .trim(from: 0, to: progress)
                .stroke(color, style: StrokeStyle(lineWidth: 20, lineCap: .round))
                .frame(width: 280, height: 280)
                .rotationEffect(.degrees(-90))
                .animation(.linear(duration: 1), value: progress)
            
            // Time text
            Text(timeString)
                .font(.system(size: 60, weight: .bold, design: .rounded))
                .foregroundColor(.primary)
        }
    }
}

#Preview {
    TimerView(timeString: "25:00", progress: 0.75, color: .red)
}
