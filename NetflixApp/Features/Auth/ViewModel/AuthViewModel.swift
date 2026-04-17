//
//  AuthViewModel.swift
//  NetflixApp
//
//  Created by Kévin PUYJALINET on 25/04/2025.
//

import Foundation
import SwiftUI

class AuthViewModel: ObservableObject {
    
    @AppStorage("name") var userName: String = ""
    @Published var email: String = ""
    
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    @Published var isShowingPassword: Bool = false
    @Published var isShowingConfirmedPassword: Bool = false
    
    @Published var isSignUp: Bool = false
    @Published var passwordCountError: String = ""
    @Published var isSuccessLog: Bool = false
    
    @Published var nameError: String = ""
    @Published var passwordError: String = ""
    @Published var emailError: String = ""
    @Published var isDeconnected: Bool = false
    @Published var isLoading: Bool = false
    
    func validateMail() -> Bool {
        guard email.contains("@") && email.contains(".") else {
            emailError = "invalid email format"
            return false
        }
        emailError = ""
        return true
    }
    
    func SuccessLogin() -> Bool {
        guard email == "admin@gmail.com" && password == "12345678" else {
            passwordCountError = "Wrong password"
            return false
        }
        userName = "Admin"
        return true
    }
    
    
    func errorMessage() {
        if email.contains("@") || email.contains(".") {
           emailError = ""
        } else {
            emailError = "Email is not conformed"
            isSuccessLog = false
        }
            
        if password.count < 8 && confirmPassword.count < 8 {
            passwordCountError = "Password must be at least 8 characters long"
            isSuccessLog = false
            } else {
                passwordCountError = ""
            }
        }
    
    func login() {
        isLoading = true
        RunAfter(1) {
            let emailIsValid = self.validateMail()
            let isSuccessLogin = self.SuccessLogin()
            if self.SuccessLogin() {
                self.isSuccessLog = true
            } else {
                self.isSuccessLog = false
            }
            self.isLoading = false
        }
    }
    func logout() {
        isLoading = true
        RunAfter(1) {
            self.isSuccessLog = false
            self.isDeconnected = true
            self.isLoading = false
        }
    }
}
