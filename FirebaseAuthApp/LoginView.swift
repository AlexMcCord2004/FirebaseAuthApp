//
//  LoginView.swift
//  FirebaseAuthApp
//
//  Created by Alex McCord on 4/19/26.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Firebase Auth Demo")
                    .font(.largeTitle)
                    .bold()

                TextField("Email", text: $authViewModel.email)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)
                    .keyboardType(.emailAddress)
                    .textFieldStyle(.roundedBorder)

                SecureField("Password", text: $authViewModel.password)
                    .textFieldStyle(.roundedBorder)

                if !authViewModel.errorMessage.isEmpty {
                    Text(authViewModel.errorMessage)
                        .foregroundColor(.red)
                        .font(.footnote)
                        .multilineTextAlignment(.center)
                }

                Button("Login") {
                    authViewModel.login()
                }
                .buttonStyle(.borderedProminent)

                Button("Create Account") {
                    authViewModel.signUp()
                }
                .buttonStyle(.bordered)

                Spacer()
            }
            .padding()
        }
    }
}
