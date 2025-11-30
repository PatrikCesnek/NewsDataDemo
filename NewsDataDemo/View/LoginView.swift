//
//  LoginView.swift
//  NewsDataDemo
//
//  Created by Patrik Cesnek on 30/11/2025.
//

import SwiftUI

struct LoginView: View {
    @Environment(\.container)
    private var container

    @State private var vm: LoginViewModel
    @State private var shouldNavigate = false

    @MainActor
    init() {
        _vm = State(
            initialValue: LoginViewModel(authStore: AppContainer.shared.auth)
        )
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Elonga News")
                    .font(.largeTitle)
                    .bold()
                    .padding(.top)

                TextField("Email", text: $vm.email)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)

                SecureField("Password", text: $vm.password)
                    .textFieldStyle(.roundedBorder)

                if let err = vm.loginError {
                    Text(err)
                        .foregroundColor(.red)
                }

                HStack {
                    Button("Login") {
                        if vm.login() {
                            container.auth.isLoggedIn = true
                            shouldNavigate = true
                        }
                    }
                    .buttonStyle(.borderedProminent)

                    Button("Skip") {
                        vm.skip()
                    }
                    .buttonStyle(.bordered)
                }

                Spacer()
            }
            .padding()
            .navigationDestination(isPresented: $shouldNavigate) {
                NewsView()
            }
        }
    }
}

#Preview {
    LoginView()
        .environment(\.container, AppContainer.shared)
}
