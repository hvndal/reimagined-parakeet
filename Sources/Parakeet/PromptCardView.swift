import SwiftUI
import UIKit

struct PromptCardView: View {
    let prompt: Prompt
    @EnvironmentObject var store: PromptStore

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            header
            Text(prompt.prompt)
                .font(.body)
                .foregroundStyle(AppTheme.ink)
                .frame(maxWidth: .infinity, alignment: .leading)
            if let output = prompt.output {
                outputBox(output)
            }
            actions
        }
        .padding(14)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(AppTheme.ink.opacity(0.06), lineWidth: 1)
        }
    }

    private var header: some View {
        HStack(spacing: 10) {
            AvatarView(username: prompt.username)
            NavigationLink {
                ProfileView(username: prompt.username)
            } label: {
                Text("@\(prompt.username)")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AppTheme.ink)
            }
            Spacer()
            Text(relativeTime(prompt.createdAt))
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    private func outputBox(_ output: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Label("output", systemImage: "terminal")
                .font(.caption.bold())
                .foregroundStyle(AppTheme.deepOrange)
            Text(output)
                .font(.callout)
                .foregroundStyle(AppTheme.ink.opacity(0.85))
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.orange.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))
    }

    private var actions: some View {
        HStack(spacing: 20) {
            Button {
                store.toggleLike(id: prompt.id)
            } label: {
                Label("\(prompt.likes)", systemImage: prompt.likedByMe ? "heart.fill" : "heart")
                    .foregroundStyle(prompt.likedByMe ? AppTheme.deepOrange : Color.secondary)
            }
            Button {
                UIPasteboard.general.string = prompt.prompt
            } label: {
                Label("Copy", systemImage: "doc.on.doc")
                    .foregroundStyle(.secondary)
            }
            Spacer()
            HStack(spacing: 6) {
                priceBadge
                categoryBadge
            }
        }
        .font(.subheadline)
    }

    private var priceBadge: some View {
        Text(priceLabel)
            .font(.caption.bold())
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(prompt.price == nil ? AppTheme.ink.opacity(0.06) : AppTheme.orange, in: Capsule())
            .foregroundStyle(prompt.price == nil ? Color.secondary : Color.white)
    }

    private var priceLabel: String {
        guard let price = prompt.price else { return "Free" }
        return String(format: "$%.2f", price)
    }

    private var categoryBadge: some View {
        Text("\(prompt.category.emoji) \(prompt.category.rawValue)")
            .font(.caption.bold())
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(AppTheme.yellow.opacity(0.4), in: Capsule())
            .foregroundStyle(AppTheme.ink)
    }

    private func relativeTime(_ date: Date) -> String {
        RelativeDateTimeFormatter().localizedString(for: date, relativeTo: Date())
    }
}

struct AvatarView: View {
    let username: String
    var size: CGFloat = 36

    private var color: Color {
        let sum = username.unicodeScalars.reduce(0) { $0 + Int($1.value) }
        return AppTheme.avatarColors[sum % AppTheme.avatarColors.count]
    }

    var body: some View {
        Text(String(username.prefix(1).uppercased()))
            .font(.system(size: size * 0.45, weight: .bold))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(color, in: Circle())
    }
}
