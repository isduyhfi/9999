# Build status — ReplayKit extension plist fix

The simulator log showed that the built `.appex/Info.plist` was synthesized without `NSExtension`, even though the source plist contains it. This revision explicitly sets `GENERATE_INFOPLIST_FILE=NO` and `INFOPLIST_FILE=$(SRCROOT)/BroadcastExtension/Info.plist` on the extension target, while retaining XcodeGen `info.path`. The XcodeGen preflight now rejects a missing or mismatched explicit plist setting.

The archive and source plist were checked locally. An Xcode/macOS simulator build was not run in this environment; Codemagic must confirm that the built product contains the dictionary and installs successfully.
