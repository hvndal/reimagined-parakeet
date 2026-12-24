import SwiftUI

struct ComposeView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var store: PromptStore

    @State private var promptText = ""
    @State private var outputText = ""
    @State private var priceText = ""
    @State private var selectedCategory = PromptCategory.writing

    private var trimmedPrompt: String {
        promptText.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var trimmedOutput: String? {
        let trimmed = outputText.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }

    private var parsedPrice: Double? {
        Double(priceText.trimmingCharacters(in: .whitespaces))
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Your prompt") {
                    TextEditor(text: $promptText)
                        .frame(minHeight: 120)
                }
                Section("Output (optional)") {
                    TextEditor(text: $outputText)
                        .frame(minHeight: 80)
                }
                Section("Category") {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(PromptCategory.allCases) { category in
                            Text("\(category.emoji) \(category.rawValue)").tag(category)
                        }
                    }
                    .pickerStyle(.menu)
                }
                Section("Marketplace (dummy)") {
                    TextField("Price (optional)", text: $priceText)
                        .keyboardType(.decimalPad)
                    Text("Leave empty for free. Dummy only — no real payments.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("New prompt")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Post") {
                        store.addPrompt(prompt: trimmedPrompt, output: trimmedOutput, category: selectedCategory, price: parsedPrice)
                        dismiss()
                    }
                    .disabled(trimmedPrompt.isEmpty)
                    .tint(AppTheme.orange)
                }
            }
        }
    }
}
