//
//  LockView.swift
//  Nai Growth
//
//  Tela de bloqueio exibida até a autenticação biométrica ser concluída.
//

import SwiftUI

struct LockView: View {
    @EnvironmentObject private var lock: AppLock

    var body: some View {
        ZStack {
            Theme.brandGradient.ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.system(size: 56, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(28)
                    .background(.white.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))

                VStack(spacing: 6) {
                    Text("Nai Growth")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.white)
                    Text("Crescimento comercial NAI")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.85))
                }

                Spacer()

                if let error = lock.lastError {
                    Text(error)
                        .font(.footnote)
                        .foregroundStyle(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }

                Button {
                    lock.authenticate()
                } label: {
                    Label("Desbloquear com \(lock.biometryLabel)", systemImage: "faceid")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .tint(.white)
                .foregroundStyle(Theme.brandDark)
                .controlSize(.large)
                .padding(.horizontal, 32)
                .padding(.bottom, 40)
            }
        }
        .onAppear { lock.authenticate() }
    }
}

#Preview {
    LockView().environmentObject(AppLock())
}
