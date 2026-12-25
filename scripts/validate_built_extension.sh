#!/usr/bin/env bash
set -euo pipefail
APP_PATH="$1"
EXT_PLIST="$APP_PATH/PlugIns/YoujinBroadcastExtension.appex/Info.plist"
if [ ! -f "$EXT_PLIST" ]; then
  echo "ERROR: built app is missing extension Info.plist: $EXT_PLIST"
  exit 1
fi
/usr/libexec/PlistBuddy -c 'Print :NSExtension' "$EXT_PLIST" >/tmp/youjin-extension-dictionary.txt || {
  echo "ERROR: built extension Info.plist has no valid NSExtension dictionary"
  plutil -p "$EXT_PLIST" || true
  exit 1
}
/usr/libexec/PlistBuddy -c 'Print :NSExtension:NSExtensionPointIdentifier' "$EXT_PLIST"
/usr/libexec/PlistBuddy -c 'Print :NSExtension:NSExtensionPrincipalClass' "$EXT_PLIST"
echo "Built ReplayKit extension Info.plist validation OK."
