//
//  ProfileRowView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 09/05/2025.
//

import SwiftUI

struct ProfileRowView: View {
    
    var name: String
    var systemImage: String
    var isLogOut: Bool
    var logOutColor: Color
    var backgroundColor: Color
    
    var body: some View {
        HStack {
            Image(systemName: systemImage)
                .foregroundStyle(.white)
                .background(
                    RoundedRectangle(cornerRadius: 5)
                        .frame(width: 27, height: 27)
                        .foregroundStyle(backgroundColor)
                )
            Text(name)
                .padding(.leading, 5)
            Spacer()
            if isLogOut == false {
                Image(systemName: "chevron.right")
                    .padding(.trailing)
            }
        }
    }
}

#Preview {
    ProfileRowView(name: "Languages", systemImage: "globe", isLogOut: false, logOutColor: .red, backgroundColor: .blue)
}
