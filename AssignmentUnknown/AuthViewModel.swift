//
//  AuthViewModel.swift
//  AssignmentUnknown
//
//  Created by Sambhav Singh on 13/04/25.
//

import Foundation
import FirebaseAuth
import GoogleSignIn
import Firebase

class AuthViewModel: ObservableObject {
    @Published var isSignedIn = false
    
    init() {
        self.isSignedIn = Auth.auth().currentUser != nil
    }

    func signInWithEmail(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                print("Email sign-in error: \(error.localizedDescription)")
            } else {
                DispatchQueue.main.async {
                    self.isSignedIn = true
                }
            }
        }
    }
    
    func signInWithGoogle() {
        guard let clientID = FirebaseApp.app()?.options.clientID else { return }

        // Create Google Sign-In configuration object.
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config

        // Get the top-most view controller
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let rootViewController = windowScene.windows.first?.rootViewController else {
            print("Could not find root view controller.")
            return
        }

        // Start the sign-in flow
        GIDSignIn.sharedInstance.signIn(withPresenting: rootViewController) { signInResult, error in
            if let error = error {
                print("Google sign-in error: \(error.localizedDescription)")
                return
            }

            guard let result = signInResult else {
                print("No result from Google Sign-In")
                return
            }

            let user = result.user
            guard let idToken = user.idToken?.tokenString else {
                print("Missing ID token")
                return
            }

            let accessToken = user.accessToken.tokenString
            let credential = GoogleAuthProvider.credential(withIDToken: idToken, accessToken: accessToken)

            Auth.auth().signIn(with: credential) { result, error in
                if let error = error {
                    print("Firebase sign-in with Google failed: \(error.localizedDescription)")
                } else {
                    DispatchQueue.main.async {
                        self.isSignedIn = true
                    }
                }
            }
        }
    }

    
    func signOut() {
        do {
            try Auth.auth().signOut()
            GIDSignIn.sharedInstance.signOut()
            self.isSignedIn = false
        } catch {
            print("Sign out failed: \(error.localizedDescription)")
        }
    }
}
