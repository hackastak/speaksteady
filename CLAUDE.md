# Teleprompter (Working Title)

Native iOS teleprompter app built with Swift and SwiftUI.

## Spec & Plan
Full spec and 7-day task list live in Obsidian:
- `~/Developer/My_Notes/1. Projects/App_Studio/Teleprompter/Teleprompter Spec.md`
- `~/Developer/My_Notes/1. Projects/App_Studio/Teleprompter/Teleprompter Tasks.md`

## Core Job & Differentiators
Read a script while looking into the front camera and record in one take, fixing the top 5 user complaints with existing teleprompter apps:
1. Transparent up-front pricing, no surprise trials, no watermark on the free tier.
2. On-device voice-follow (`SpeechAnalyzer`/`SpeechTranscriber`) with steady-pace fallback if recognition stalls.
3. Reliable local storage (SwiftData/files + Files export + iCloud backup) so scripts and takes are never lost.
4. Script positioned right under the front camera lens so eye line stays natural.
5. Rock-solid external mic handling (`AVAudioSession` route changes; test with DJI Mic 3 over USB-C and Bluetooth, plus AirPods).

## Stack
- Swift 6 / SwiftUI (iOS 26.0+)
- `AVFoundation` + `AVAudioSession`
- `SpeechAnalyzer` / `SpeechTranscriber`
- SwiftData / local files
- StoreKit 2 (no backend)
- Project generated with XcodeGen (`project.yml`)

## CLI Workflow
```bash
# Generate .xcodeproj after adding/moving files
xcodegen generate

# Set up Neovim sourcekit-lsp integration (once after xcodegen)
xcode-build-server config -project Teleprompter.xcodeproj -scheme Teleprompter

# Build for iOS Simulator
xcodebuild -project Teleprompter.xcodeproj -scheme Teleprompter -destination 'generic/platform=iOS Simulator' build | xcbeautify

# Run unit tests
xcodebuild test -project Teleprompter.xcodeproj -scheme Teleprompter -destination 'platform=iOS Simulator,name=iPhone 17 Pro' | xcbeautify
```
