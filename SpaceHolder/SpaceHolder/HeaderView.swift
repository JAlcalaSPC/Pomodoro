//
//  HeaderView.swift
//  SpaceHolder
//
//  Created by tester on 10/2/25.
//

import SwiftUI

struct HeaderView: View {
    let sessionType: SessionType
    let pomodoroCount: Int
    
    var body: some View {
        VStack(spacing: 8) {
            Text(sessionType.title)
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.primary)
            
            Text("Pomodoro #\(pomodoroCount + 1)")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding(.top, 60)
    }
}

#Preview {
    HeaderView(sessionType: .work, pomodoroCount: 3)
}
