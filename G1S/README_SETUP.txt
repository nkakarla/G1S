G1S Sources Only (for a real Xcode iOS App project)

Why: Xcode project files (.pbxproj) are versioned and must be created/owned by Xcode.
This zip contains clean SwiftUI source files + recommended Info.plist snippets.

Steps:
1) Xcode -> File -> New -> Project -> iOS -> App
   - Product Name: G1S
   - Interface: SwiftUI
   - Language: Swift
   - Organization Identifier: com.eperf
   - Bundle Identifier: com.eperf.g1s
2) Delete ContentView.swift (optional)
3) Drag the Swift files from this zip into the new project (check "Copy items if needed")
4) Replace the contents of your G1SApp.swift with the one in this zip
5) Run on simulator/device.

OAuth URL Scheme (optional):
- Target -> Info -> URL Types -> add scheme: com.eperf.g1s
- Redirect URI: com.eperf.g1s:/oauth2redirect
