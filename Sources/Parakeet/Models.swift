import Foundation

enum PromptCategory: String, CaseIterable, Identifiable, Equatable {
    case writing = "Writing"
    case coding = "Coding"
    case marketing = "Marketing"
    case design = "Design"
    case business = "Business"
    case fun = "Fun"

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .writing: return "✍️"
        case .coding: return "💻"
        case .marketing: return "📣"
        case .design: return "🎨"
        case .business: return "💼"
        case .fun: return "😄"
        }
    }
}

struct Prompt: Identifiable, Equatable {
    let id: UUID
    let username: String
    let category: PromptCategory
    let prompt: String
    let output: String?
    let price: Double?
    let createdAt: Date
    var likes: Int
    var likedByMe: Bool

    init(
        id: UUID = UUID(),
        username: String,
        category: PromptCategory,
        prompt: String,
        output: String? = nil,
        price: Double? = nil,
        createdAt: Date = Date(),
        likes: Int = 0,
        likedByMe: Bool = false
    ) {
        self.id = id
        self.username = username
        self.category = category
        self.prompt = prompt
        self.output = output
        self.price = price
        self.createdAt = createdAt
        self.likes = likes
        self.likedByMe = likedByMe
    }
}

enum MockData {
    static let currentUser = "you"

    static var prompts: [Prompt] {
        let now = Date()
        return [
            Prompt(
                username: "lorikeet",
                category: .writing,
                prompt: "Write a haiku about a messy GPU cluster",
                output: "pixels burn bright\nfans scream at midnight\nsleep is a cache miss",
                createdAt: now.addingTimeInterval(-5_400),
                likes: 42
            ),
            Prompt(
                username: "promptpiper",
                category: .fun,
                prompt: "Explain quantum computing to me like I'm a golden retriever",
                createdAt: now.addingTimeInterval(-10_800),
                likes: 128,
                likedByMe: true
            ),
            Prompt(
                username: "gpu_goblin",
                category: .coding,
                prompt: "Roast my code in the style of a disappointed head of department",
                output: "This variable is named data2_FINAL. I have questions.",
                price: 2.99,
                createdAt: now.addingTimeInterval(-21_600),
                likes: 87
            ),
            Prompt(
                username: "mistral_maz",
                category: .marketing,
                prompt: "Write a launch tweet for my AI app that doesn't sound cringe",
                output: "we put the 'ai' in 'aitch-ee-oh-oh'. anyway here's the link ⬇️",
                price: 4.99,
                createdAt: now.addingTimeInterval(-43_200),
                likes: 203
            ),
            Prompt(
                username: "nullpointer",
                category: .business,
                prompt: "Draft a follow-up email after a job interview that isn't needy",
                output: "Hi [Name], thanks again for the chat. Really enjoyed learning about...",
                createdAt: now.addingTimeInterval(-86_400),
                likes: 56
            ),
            Prompt(
                username: "pixel_pete",
                category: .design,
                prompt: "Suggest a colour palette for a brutalist coffee brand",
                output: "espresso #3B2F2F, cream #FFF3E0, accent orange #FA520F",
                price: 1.99,
                createdAt: now.addingTimeInterval(-172_800),
                likes: 91
            )
        ]
    }
}
