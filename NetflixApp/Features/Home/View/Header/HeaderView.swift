//
//  HeaderView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 25/04/2025.
//

import SwiftUI

struct HeaderView: View {
    @EnvironmentObject var viewModel: AuthViewModel
    var body: some View {
        HStack {
            Image(systemName: "line.3.horizontal")
                .foregroundStyle(.black)
            Spacer()
            Image("Logo")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 60, height: 25)
            Spacer()
            
            NavigationLink {
                    ProfileView()
            } label: {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .frame(width: 30, height: 30)
                        .foregroundStyle(.white)
            }
        }.padding(.horizontal)
    }
}

#Preview {
    HeaderView()
        .environmentObject(AuthViewModel())
}
