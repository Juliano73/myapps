//
//  AppLock.swift
//  Nai Growth
//
//  Trava do app por biometria (Face ID / Touch ID), espelhando o
//  desbloqueio do app Android (expo-local-authentication).
//

import Foundation
import LocalAuthentication

@MainActor
final class AppLock: ObservableObject {
    /// Quando true, o conteúdo do app fica protegido por trás da tela de bloqueio.
    @Published var isLocked = true
    @Published var lastError: String?

    /// Tipo de biometria disponível no dispositivo (para rotular o botão).
    var biometryLabel: String {
        let context = LAContext()
        _ = context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil)
        switch context.biometryType {
        case .faceID:  return "Face ID"
        case .touchID: return "Touch ID"
        default:       return "biometria"
        }
    }

    func authenticate() {
        let context = LAContext()
        context.localizedFallbackTitle = "Usar senha do aparelho"

        var policyError: NSError?
        // Usa biometria com fallback para senha do dispositivo.
        let policy: LAPolicy = .deviceOwnerAuthentication
        guard context.canEvaluatePolicy(policy, error: &policyError) else {
            // Sem biometria/senha configurada: libera para não travar o usuário.
            lastError = policyError?.localizedDescription
            isLocked = false
            return
        }

        context.evaluatePolicy(policy,
                               localizedReason: "Desbloqueie o Nai Growth") { [weak self] success, error in
            Task { @MainActor in
                guard let self else { return }
                if success {
                    self.isLocked = false
                    self.lastError = nil
                } else {
                    self.lastError = error?.localizedDescription ?? "Falha na autenticação"
                }
            }
        }
    }

    func lock() { isLocked = true }
}
