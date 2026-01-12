//
//  LoginView.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 1/10/26.
//


import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack {
            TextField("Email", text: $email)
            SecureField("Password", text: $password)
            Button("Sign In") {
                authVM.signIn(email: email, password: password)
            }
        }
        .padding()
    }
}
