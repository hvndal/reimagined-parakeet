import Foundation

final class PromptStore: ObservableObject {
    @Published var prompts: [Prompt]

    init(prompts: [Prompt] = MockData.prompts) {
        self.prompts = prompts
    }

    func addPrompt(prompt: String, output: String?, category: PromptCategory, price: Double? = nil, username: String = MockData.currentUser) {
        let newPrompt = Prompt(username: username, category: category, prompt: prompt, output: output, price: price)
        prompts.insert(newPrompt, at: 0)
    }

    func toggleLike(id: UUID) {
        guard let index = prompts.firstIndex(where: { $0.id == id }) else { return }
        if prompts[index].likedByMe {
            prompts[index].likes -= 1
            prompts[index].likedByMe = false
        } else {
            prompts[index].likes += 1
            prompts[index].likedByMe = true
        }
    }

    func prompts(by username: String) -> [Prompt] {
        prompts.filter { $0.username == username }
    }
}
