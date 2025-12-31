# Mini Chat Application

A Flutter-based mini chat application with three main tabs, custom AppBar switcher, and real-time message fetching from open-source APIs.

## Features

### Main Navigation
- **Home Tab** (Functional): Contains Users List and Chat History with custom top-tab switcher
- **Offers Tab** (Placeholder): Placeholder screen
- **Settings Tab** (Placeholder): Placeholder screen

### Home Screen Features
1. **Custom AppBar Switcher**
   - Two-option switcher (Users List / Chat History) positioned in the center of AppBar
   - Scrolls away when user scrolls down
   - Reappears when user scrolls up

2. **Users List Tab**
   - Scrollable list of users with avatar initials and names
   - Floating Action Button (FAB) to add new users
   - Tap on user to navigate to Chat Screen
   - Scroll position preserved when switching tabs

3. **Chat History Tab**
   - List of previous chat sessions with:
     - User avatar and name
     - Last message preview
     - Last chat time (formatted as "2 min ago", "Yesterday", etc.)
     - Unread message badges
   - Scroll position preserved when switching tabs

### Chat Screen
- **Sender Messages** (Right-aligned)
  - Blue rounded bubbles
  - Avatar initial 'Y' for current user
  - Timestamps below messages

- **Receiver Messages** (Left-aligned)
  - Grey rounded bubbles
  - Avatar initial of receiver
  - Messages fetched from real open-source API (dummyjson.com/comments)
  - Timestamps below messages

- **Bonus Feature**: Long press on any message to see word meaning in a bottom sheet (using dictionary API)

## Architecture

### Project Structure
```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── user.dart
│   ├── message.dart
│   └── chat.dart
├── providers/                # State management
│   └── chat_provider.dart
├── services/                 # API services
│   └── api_service.dart
├── screens/                  # UI screens
│   ├── main_screen.dart
│   ├── home_screen.dart
│   ├── chat_screen.dart
│   ├── add_user_dialog.dart
│   ├── offers_screen.dart
│   └── settings_screen.dart
└── widgets/                  # Reusable widgets
    ├── custom_app_bar_switcher.dart
    ├── user_list_item.dart
    ├── chat_history_item.dart
    ├── message_bubble.dart
    └── word_meaning_bottom_sheet.dart
```

### State Management
- Uses **Provider** package for state management
- `ChatProvider` manages:
  - Users list
  - Chat sessions
  - Messages
  - Scroll controllers for position preservation

### API Integration
- **Receiver Messages**: Fetched from `https://dummyjson.com/comments?limit=10`
- **Word Meanings**: Fetched from `https://api.dictionaryapi.dev/api/v2/entries/en/{word}`

## Dependencies

- `flutter`: SDK
- `http: ^1.2.0`: For API calls
- `provider: ^6.1.1`: For state management
- `intl: ^0.19.0`: For date/time formatting

## Getting Started

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run the app**:
   ```bash
   flutter run
   ```

3. **Build APK**:
   ```bash
   flutter build apk --release
   ```

## Usage

1. **Add Users**: Tap the floating action button (+) on the Users tab to add a new user
2. **Start Chat**: Tap on any user from the Users List or Chat History to open the chat screen
3. **Send Messages**: Type a message and tap send. The app will automatically fetch a random response from the API
4. **View Word Meaning**: Long press on any message to see the meaning of the first word in a bottom sheet

## UI/UX Highlights

- Modern Material Design 3
- Smooth scroll animations
- Preserved scroll positions
- Responsive AppBar behavior
- Colorful avatar initials
- Clean message bubble design
- Empty state handling
- Loading indicators for API calls

## Error Handling

- Graceful handling of API failures
- Empty state screens for no data
- Null safety throughout the codebase

## Testing

The project structure supports unit and integration tests. Test files can be added in the `test/` directory.

## Notes

- All user data is stored in memory (not persisted)
- Receiver messages are fetched from a public API and may not be contextually relevant
- Word meaning feature uses a free dictionary API
