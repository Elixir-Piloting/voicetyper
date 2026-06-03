#!/bin/bash
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"

echo "→ installing voicetyper…"

cp "$DIR/voicetyper" ~/.local/bin/voicetyper
chmod +x ~/.local/bin/voicetyper

if [ -f "$DIR/voicetyper.desktop" ]; then
  mkdir -p ~/.local/share/applications
  cp "$DIR/voicetyper.desktop" ~/.local/share/applications/
fi

if [ -f "$DIR/voicetyper-autostart.desktop" ]; then
  mkdir -p ~/.config/autostart
  cp "$DIR/voicetyper-autostart.desktop" ~/.config/autostart/
fi

~/.local/bin/voicetyper --kill 2>/dev/null || true
sleep 0.5
nohup ~/.local/bin/voicetyper > /dev/null 2>&1 &

echo "→ done. daemon restarted."
