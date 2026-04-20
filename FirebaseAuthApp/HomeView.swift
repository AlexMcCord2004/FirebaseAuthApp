//
//  HomeView.swift
//  FirebaseAuthApp
//
//  Created by Alex McCord on 4/19/26.
//

import SwiftUI
import FirebaseAuth

struct HomeView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Home Screen")
                    .font(.largeTitle)
                    .bold()

                Text("You are logged in.")

                Text(Auth.auth().currentUser?.email ?? "Unknown user")
                    .font(.headline)

                Button("Logout") {
                    authViewModel.logout()
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}
