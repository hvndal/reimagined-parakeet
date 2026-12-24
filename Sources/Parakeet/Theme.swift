import SwiftUI

enum AppTheme {
    static let orange = Color(hex: "FA520F")
    static let deepOrange = Color(hex: "E10500")
    static let gold = Color(hex: "FFAF00")
    static let yellow = Color(hex: "FFD800")
    static let tangerine = Color(hex: "FF8205")
    static let paper = Color(hex: "FBFBF8")
    static let ink = Color(hex: "18181B")

    static let avatarColors: [Color] = [orange, deepOrange, tangerine, gold]
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        guard hex.count == 6, let int = UInt64(hex, radix: 16) else {
            self.init(.white)
            return
        }
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(.sRGB, red: r, green: g, blue: b)
    }
}
