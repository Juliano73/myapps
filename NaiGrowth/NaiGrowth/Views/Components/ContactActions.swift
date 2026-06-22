//
//  ContactActions.swift
//  Nai Growth
//
//  Ações rápidas de contato em uma oportunidade — ligar, WhatsApp, traçar
//  rota (Apple Maps) e abrir LinkedIn. Espelha os deep links do app Android
//  (tel:, wa.me, maps, linkedin).
//

import SwiftUI

struct ContactActions: View {
    let lead: Lead
    @Environment(\.openURL) private var openURL

    var body: some View {
        HStack(spacing: 12) {
            if let phone = lead.phone, let digits = sanitized(phone) {
                actionButton("Ligar", "phone.fill", Theme.brand) {
                    open("tel://\(digits)")
                }
                actionButton("WhatsApp", "message.fill", Color(red: 0.13, green: 0.7, blue: 0.3)) {
                    open("https://wa.me/\(digits)")
                }
            }
            if let address = lead.address,
               let q = address.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) {
                actionButton("Rota", "map.fill", Theme.barBlue) {
                    open("http://maps.apple.com/?daddr=\(q)")
                }
            }
            if let linkedin = lead.linkedin {
                actionButton("LinkedIn", "link", Theme.brandDark) {
                    open(linkedin)
                }
            }
        }
    }

    private func actionButton(_ title: String, _ icon: String,
                              _ tint: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .semibold))
                    .frame(width: 46, height: 46)
                    .background(tint.opacity(0.15))
                    .foregroundStyle(tint)
                    .clipShape(Circle())
                Text(title).font(.caption2)
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }

    private func open(_ string: String) {
        guard let url = URL(string: string) else { return }
        openURL(url)
    }

    /// Mantém apenas dígitos (formato esperado por tel:/wa.me).
    private func sanitized(_ phone: String) -> String? {
        let digits = phone.filter(\.isNumber)
        return digits.isEmpty ? nil : digits
    }
}
