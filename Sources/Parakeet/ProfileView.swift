import SwiftUI

struct ProfileView: View {
    let username: String
    @EnvironmentObject var store: PromptStore

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                VStack(spacing: 10) {
                    AvatarView(username: username, size: 72)
                    Text("@\(username)")
                        .font(.title2.bold())
                        .foregroundStyle(AppTheme.ink)
                    Text("\(store.prompts(by: username).count) prompts")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 24)
                .padding(.bottom, 8)

                ForEach(store.prompts(by: username)) { prompt in
                    PromptCardView(prompt: prompt)
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 40)
        }
        .background(AppTheme.paper)
        .navigationBarTitleDisplayMode(.inline)
    }
}
