#!/usr/bin/env bash
# Runs the unit tests. The standalone Command Line Tools may need explicit
# search paths for the Swift Testing macro plugin and runtime frameworks.
set -euo pipefail
cd "$(dirname "$0")/.."

DEVELOPER_ROOT=$(xcode-select -p)
PLUGINS="$DEVELOPER_ROOT/usr/lib/swift/host/plugins/testing"
if [[ -d "$PLUGINS" ]]; then
  FLAGS=(-Xswiftc -plugin-path -Xswiftc "$PLUGINS")
  FRAMEWORKS="$DEVELOPER_ROOT/Library/Developer/Frameworks"
  if [[ -d "$FRAMEWORKS/Testing.framework" ]]; then
    FLAGS+=(
      -Xswiftc -F -Xswiftc "$FRAMEWORKS"
      -Xlinker -rpath -Xlinker "$FRAMEWORKS"
      -Xlinker -rpath -Xlinker "$DEVELOPER_ROOT/Library/Developer/usr/lib"
    )
  fi
  exec swift test "${FLAGS[@]}" "$@"
fi

exec swift test "$@"
