//
//  ContentView.swift
//  AssignmentUnknown
//
//  Created by Sambhav Singh on 13/04/25.
//

import SwiftUI
import FirebaseAuth

struct ContentView: View {
    @StateObject var authViewModel = AuthViewModel()

    var body: some View {
        NavigationView {
            if authViewModel.isSignedIn {
                VStack {
                    Text("Welcome, \(Auth.auth().currentUser?.email ?? "User")")
                    Button("Sign Out") {
                        authViewModel.signOut()
                    }
                    .foregroundColor(.red)
                }
            } else {
                SignInView()
                    .environmentObject(authViewModel)
            }
        }
    }
}


#Preview {
    ContentView()
}
