# Fork development notes

This branch builds on the upstream `macos-26` development branch of Ice by Jordan Baird. It includes three attributed cherry-picks from upstream PR #911 addressing menu-bar PID cache churn, Control Center reparenting, and accessibility hit testing. These changes require further runtime validation.

## Building

Open `Ice.xcodeproj` in Xcode or run `xcodebuild -scheme Ice -configuration Debug CODE_SIGNING_ALLOWED=NO build`. The project targets macOS 14 and later. Unsigned Debug and Release builds were compiled with Xcode 27.0 on Apple silicon running macOS 26.6.1; this does not establish compatibility with other Macs or OS versions.

`Vendor/CompactSlider` contains CompactSlider 1.2.1 under its MIT license, with a narrow SwiftUI opacity ambiguity fix for the newer SDK. The original license is included in that directory.

## Current limitations

- The fork uses separate app and XPC bundle identifiers. Set an appropriate development team and signing identity for distribution; local ad-hoc signing is only for testing and is not notarization.
- Automatic updates are disabled. There is no signed update feed for this fork; it must not use the upstream feed.
- The Debug app has reached the permissions screen, but menu-bar behavior, the Ice Bar, relaunch, multi-display behavior, and older systems have not yet been validated. Accessibility access is required to manage items; Screen Recording access is optional but needed for item images.
- Validate with a signed build and the required permissions before calling this release-ready. Test restore and quit paths as well as menu-bar item movement and clicks.
