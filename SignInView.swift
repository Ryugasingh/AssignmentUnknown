//
//  SignInView.swift
//  AssignmentUnknown
//
//  Created by Sambhav Singh on 13/04/25.
//

import SwiftUI
import GoogleSignInSwift

struct SignInView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 20) {
            TextField("Email", text: $email)
                .autocapitalization(.none)
                .textFieldStyle(.roundedBorder)
            
            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
            
            Button("Sign In with Email") {
                authViewModel.signInWithEmail(email: email, password: password)
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            GoogleSignInButton {
                authViewModel.signInWithGoogle()
            }
            .frame(height: 50)
            .padding(.horizontal)
        }
        .padding()
    }
}

#Preview {
    SignInView()
}
