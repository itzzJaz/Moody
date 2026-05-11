# Moody
<img width="279" height="594" alt="Screenshot 2026-05-11 at 10 22 54 PM" src="https://github.com/user-attachments/assets/9d40be70-0605-45a6-8eaf-28d45fb61f11" />


Moody is a lightweight SwiftUI app that lifts your mood with small, delightful interactions. It greets you by name, plays a looping “Happy Vibes” soundscape, and fetches an uplifting quote to brighten your day—all wrapped in a clean, colorful interface.

# Features

• Personalized greeting using your saved name
• Animated “breathing” smiley that gently pulses to encourage calm
• Daily quote fetched asynchronously and displayed in a friendly GroupBox
• Inline audio playback (play/pause) with a looping “Happy” track
• Theming with custom colors for a cohesive, cheerful look
# MOODS IMAGES:
<img width="279" height="594" alt="Screenshot 2026-05-11 at 10 22 45 PM" src="https://github.com/user-attachments/assets/90d0d519-3eb9-47e1-a860-26b0f3ee2144" />
<img width="279" height="594" alt="Screenshot 2026-05-11 at 10 23 03 PM" src="https://github.com/user-attachments/assets/9460b11e-22b4-4123-aee2-23d1d2a0885f" />
<img width="279" height="594" alt="Screenshot 2026-05-11 at 10 22 59 PM" src="https://github.com/user-attachments/assets/5deb4920-50b1-4d39-9c6b-b1581eff9f02" />
and more...


# Tech Highlights

• SwiftUI for the UI and layout
• Async/await for fetching quotes without blocking the UI
• AVFoundation’s AVAudioPlayer for simple, reliable audio playback
• State-driven UI with @​State properties controlling animation, audio, and content
• Clean, readable structure that’s easy to extend with more moods or activities

# How It Works

• On appear, the view:
   • Triggers a gentle, repeating scale animation on the smiley.
   • Asynchronously fetches a quote and updates the displayed text.
   • Starts looping background audio (“Happy.mp3”) until paused.
• The play/pause button toggles the AVAudioPlayer and updates UI state.
• The app uses a custom color palette (e.g., Color​.happy, Color​.​FONT) for consistent styling.

# What You’ll Need

• A bundled audio file named Happy​.mp3 in the app target.
• A Data​.name source (likely a user profile or settings value).
• A get​Quote() async function that returns a quote with body and optional author.
• Custom colors defined for Color​.happy and Color​.​FONT.


# Why This Exists

Sometimes the smallest nudge matters. Moody gives you a quick, friendly boost—no clutter, no pressure—just a smile, a thought, and a vibe.

# How to use

I cant pay the 99$ per year apple fee hence u will need to build it your self , its simple really load this project into X-CODE and just check a youtube vid on it.
