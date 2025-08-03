//
//  AssignmentUnknownApp.swift
//  AssignmentUnknown
//
//  Created by Sambhav Singh on 13/04/25.
//

import SwiftUI
import Firebase
import GoogleSignIn
import GoogleSignInSwift

@main
struct AssignmentUnknownApp: App {
    
    init() {
            FirebaseApp.configure()
        }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
