# Parakeet 🦜

A colourful prompt library iOS app — post prompts, browse others by username or category, peek at their outputs (optional). White + Mistral orange palette. Dummy marketplace layer on top: prompts can be free or tagged with a price.

Frontend only for now, running on mock data in memory. No real payments, no backend yet. Supabase coming later.

## Run it

1. Open `Package.swift` in **Xcode 15+**.
2. Pick the **Parakeet** scheme and an iOS simulator (iOS 16+).
3. Product → Run ▶️

## Features

- Feed of prompt cards (X-style), white cards on paper-white background
- Browse by category: Writing, Coding, Marketing, Design, Business, Fun
- Mistral palette: orange `#FA520F`, gold `#FFAF00`, yellow `#FFD800`, red `#E10500`
- Post a prompt with optional output, category and price (plus button)
- Dummy marketplace: **Free** or **$X.XX** badge on every card — no real payments
- Tap a username to view their profile and prompts
- Like buttons and copy-prompt-to-clipboard
- All data is mock/in-memory — resets when the app restarts

## Structure

- `Sources/Parakeet/Theme.swift` — Mistral colour palette
- `Sources/Parakeet/Models.swift` — `Prompt` + `PromptCategory` models, mock data
- `Sources/Parakeet/PromptStore.swift` — in-memory store (swap for Supabase later)
- `Sources/Parakeet/FeedView.swift` — main feed with category filters
- `Sources/Parakeet/PromptCardView.swift` — prompt card + avatar + price/category badges
- `Sources/Parakeet/ComposeView.swift` — new prompt sheet (incl. dummy price field)
- `Sources/Parakeet/ProfileView.swift` — user profile
