//
//  LoginView.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 23/04/2025.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var motionManager = MotionManager()
    @EnvironmentObject var viewModel: AuthViewModel
//    @EnvironmentObject var appData: AppData
    @Environment(AppData.self) var appData
    @State var shakeOffset: CGFloat = 0
    var body: some View {
        NavigationStack {
            ZStack {
                    
                    VStack(spacing: 30) {
                        netflixLogo()
                        
                        if viewModel.isSignUp {
                    withAnimation(.bouncy(duration: 0.2)) {
                            HStack {
                                    Image(systemName: "person")
                                        .padding(.leading, 55)
                                    
                                TextField("User Name", text: $viewModel.userName)
                                    
                                }
                                .foregroundStyle(.white.opacity(0.5))
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .foregroundStyle(.white.opacity(0.3))
                                        .frame(width: 340, height: 40)
                                )
                            }
                        }
                        
                        VStack(alignment: .leading) {
                            
                            if !viewModel.emailError.isEmpty {
                                Text(viewModel.emailError)
                                    .font(.caption)
                                    .padding(.leading, 55)
                                    .padding(.bottom, 10)
                                    .foregroundStyle(.red)
                            }
                            
                            HStack {
                                
                                Image(systemName: "envelope")
                                    .padding(.leading, 55)
                                
                                TextField("Email", text: $viewModel.email)
                                    .autocorrectionDisabled(true)
                                    .textInputAutocapitalization(.never)
                                
                            }
                            .foregroundStyle(.white.opacity(0.5))
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .foregroundStyle(.white.opacity(0.3))
                                    .frame(width: 340, height: 40)
                            )
                        }
                        
                        VStack(alignment: .leading) {
                            
                            if !viewModel.passwordCountError.isEmpty {
                                Text(viewModel.passwordCountError)
                                    .font(.caption)
                                    .padding(.leading, 55)
                                    .padding(.bottom, 10)
                                    .foregroundStyle(.red)
                            }
                            
                            HStack {
                                
                                Image(systemName: "lock")
                                    .padding(.leading, 55)
                                
                                if viewModel.isShowingPassword {
                                    TextField("Password", text: $viewModel.password)
                                } else {
                                    SecureField("Password", text: $viewModel.password)
                                }
                                
                                Button {
                                    viewModel.isShowingPassword.toggle()
                                } label: {
                                    Image(systemName: viewModel.isShowingPassword ? "eye" : "eye.slash")
                                        .padding(.trailing, 55)
                                }
                            }
                            .foregroundStyle(.white.opacity(0.5))
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .foregroundStyle(.white.opacity(0.3))
                                    .frame(width: 340, height: 40)
                            )
                        }
                        
                        if viewModel.isSignUp {
                            withAnimation(.bouncy(duration: 02)) {
                                HStack {
                                    Image(systemName: "lock")
                                        .padding(.leading, 55)
                                    
                                    if viewModel.isShowingConfirmedPassword {
                                        TextField("Confirmed password", text: $viewModel.confirmPassword)
                                    } else {
                                        SecureField("Confirmed password", text: $viewModel.confirmPassword)
                                    }
                                    
                                    Button {
                                        viewModel.isShowingConfirmedPassword.toggle()
                                    } label: {
                                        Image(systemName: viewModel.isShowingConfirmedPassword ? "eye" : "eye.slash")
                                            .padding(.trailing, 55)
                                    }
                                    
                                }.foregroundStyle(.white.opacity(0.5))
                                 .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .foregroundStyle(.white.opacity(0.3))
                                        .frame(width: 340, height: 40)
                                )
                            }
                        }
                        
                        VStack {
                            if viewModel.isSignUp {
                                if !viewModel.passwordError.isEmpty {
                                    Text(viewModel.isDeconnected ? "" : viewModel.passwordError)
                                        .font(.caption)
                                        .padding(.bottom, 10)
                                        .foregroundStyle(.red)
                                }
                            }
                            
                            if viewModel.isDeconnected {
                                    Text("You are now logged out")
                                        .font(.caption)
                                        .foregroundStyle(.red)
                                        .padding(.bottom, 10)
                            }
                            
                            Button {
                                viewModel.login()
                            } label: {
                                
                                if viewModel.isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle())
                                        .frame(width: 340, height: 40)
                                } else {
                                    Text(viewModel.isSignUp ? "Sign up" : "Sign in")
                                        .foregroundStyle(.white)
                                        .bold()
                                        .frame(width: 340, height: 40)
                                }
                            }
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .foregroundStyle(viewModel.email.isEmpty || viewModel.password.isEmpty ? .red.opacity(0.5) : .red)
                            )
                            .disabled(viewModel.email.isEmpty || viewModel.password.isEmpty)
                            .offset(x: shakeOffset)
                            .animation(.default, value: shakeOffset)
                            
                            HStack {
                                
                                Button {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        viewModel.isSignUp.toggle()
                                    }
                                } label: {
                                    Text(viewModel.isSignUp ? "Have an account ?" : "Don't have an account ?")
                                    Text(viewModel.isSignUp ? "Sign in" : "Sign up")
                                        .bold()
                                }
                                                                    
                                Spacer()
                                
                                NavigationLink(destination: EmptyView()) {
                                    Text("Forgot your password ?")
                                }
                            }.font(.caption)
                             .foregroundStyle(.white)
                             .padding(.horizontal, 45)
                             .padding(.top, 1)
                        }.padding(.top)
                    }.background(
                        RoundedRectangle(cornerRadius: 15)
                            .frame(width: 380, height: viewModel.isSignUp ? 500 : 400)
                            .foregroundStyle(.ultraThinMaterial)
                )
            }
//            HStack(spacing: 65) {
//                Text("Privacy policy")
//    //            Spacer()
//                Text("Terms of service")
//            }
//            .font(.caption)
        }
    }
    
    @ViewBuilder
    func netflixLogo() -> some View {
        Image("N")
            .resizable()
            .frame(width: 50, height: 90)
            .padding()
    }
//    func triggerShake() {
//        let animationValues: [CGFloat] = [0, -10, 10, -10, 10, -5, 5, 0]
//        
//        for (index, value) in animationValues.enumerated() {
//            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.05) {
//                withAnimation {
//                    self.shakeOffset = value
//                }
//            }
//        }
//    }
}

#Preview {
    LoginView()
        .environmentObject(AuthViewModel())
//        .environmentObject(AppData())
        .environment(AppData())
    .preferredColorScheme(.dark)
}
