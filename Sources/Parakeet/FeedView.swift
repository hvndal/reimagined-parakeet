import SwiftUI

struct FeedView: View {
    @EnvironmentObject var store: PromptStore
    @State private var showingCompose = false
    @State private var selectedCategory: PromptCategory?

    private var filteredPrompts: [Prompt] {
        guard let selectedCategory else { return store.prompts }
        return store.prompts.filter { $0.category == selectedCategory }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    header
                    categoryFilters
                    if filteredPrompts.isEmpty {
                        Text("No prompts in here yet — be the first!")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.vertical, 24)
                    } else {
                        ForEach(filteredPrompts) { prompt in
                            PromptCardView(prompt: prompt)
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 40)
            }
            .background(AppTheme.paper)
            .navigationBarHidden(true)
            .overlay(alignment: .bottomTrailing) {
                Button {
                    showingCompose = true
                } label: {
                    Image(systemName: "plus")
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                        .frame(width: 56, height: 56)
                        .background(AppTheme.orange, in: Circle())
                        .shadow(radius: 6)
                }
                .padding(24)
            }
            .sheet(isPresented: $showingCompose) {
                ComposeView()
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 8) {
                Text("🦜")
                    .font(.largeTitle)
                Text("Parakeet")
                    .font(.largeTitle.bold())
                    .foregroundStyle(AppTheme.ink)
                Text("beta")
                    .font(.caption.bold())
                    .foregroundStyle(AppTheme.ink)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(AppTheme.yellow, in: Capsule())
            }
            Text("the prompt library. post prompts, steal others'.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 16)
        .padding(.bottom, 8)
    }

    private var categoryFilters: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                categoryChip(nil)
                ForEach(PromptCategory.allCases) { category in
                    categoryChip(category)
                }
            }
        }
    }

    private func categoryChip(_ category: PromptCategory?) -> some View {
        let isSelected = selectedCategory == category
        return Button {
            withAnimation { selectedCategory = category }
        } label: {
            HStack(spacing: 4) {
                if let category {
                    Text(category.emoji)
                }
                Text(category?.rawValue ?? "All")
            }
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(isSelected ? AppTheme.orange : Color.white, in: Capsule())
            .foregroundStyle(isSelected ? Color.white : AppTheme.ink)
        }
    }
}
