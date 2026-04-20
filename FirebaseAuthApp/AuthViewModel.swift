//
//  AuthViewModel.swift
//  FirebaseAuthApp
//
//  Created by Alex McCord on 4/19/26.
//

import Foundation
import Combine
import FirebaseAuth

final class AuthViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var errorMessage = ""
    @Published var isLoggedIn = false

    private var authHandle: AuthStateDidChangeListenerHandle?

    init() {
        listenForAuthState()
    }

    func listenForAuthState() {
        authHandle = Auth.auth().addStateDidChangeListener { _, user in
            DispatchQueue.main.async {
                self.isLoggedIn = (user != nil)
            }
        }
    }

    func signUp() {
        errorMessage = ""

        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter an email and password."
            return
        }

        Auth.auth().createUser(withEmail: email, password: password) { _, error in
            DispatchQueue.main.async {
                if let error = error as NSError? {
                    print("SIGNUP ERROR CODE:", error.code)
                    print("SIGNUP ERROR DOMAIN:", error.domain)
                    print("SIGNUP ERROR:", error.localizedDescription)
                    print("SIGNUP USERINFO:", error.userInfo)

                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }

    func login() {
        errorMessage = ""

        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter an email and password."
            return
        }

        Auth.auth().signIn(withEmail: email, password: password) { _, error in
            DispatchQueue.main.async {
                if let error = error as NSError? {
                    print("LOGIN ERROR CODE:", error.code)
                    print("LOGIN ERROR DOMAIN:", error.domain)
                    print("LOGIN ERROR:", error.localizedDescription)
                    print("LOGIN USERINFO:", error.userInfo)

                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }

    func logout() {
        errorMessage = ""

        do {
            try Auth.auth().signOut()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    deinit {
        if let authHandle = authHandle {
            Auth.auth().removeStateDidChangeListener(authHandle)
        }
    }
}
