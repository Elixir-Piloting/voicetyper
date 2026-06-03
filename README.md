# voicetyper

Voice dictation with AI cleanup and context-aware writing modes.

Hold **Ctrl+Super** to dictate, release to auto-paste.

## Features

- **Live streaming transcription** — see text in real-time via OSD and web UI
- **AI cleanup** — removes filler words, fixes punctuation (via Ollama or OpenRouter)
- **Context-aware modes** — auto-detects active window and uses matching mode:
  - **General** — clean filler, fix punctuation
  - **Email** — professional tone, coherent body (triggers on Gmail, Outlook, etc.)
  - **Code** — preserves jargon, camelCase, snake_case (triggers on terminals, VS Code, etc.)
- **Custom text replacements** — fix autocorrections (e.g. "shadcn ui" → "shadcn/ui")
- **Terminal-aware pasting** — Ctrl+V for normal apps, Ctrl+Shift+V for terminals
- **Web UI** — settings, live view, retry/paste at `http://localhost:8765`

## Requirements

- Linux with Hyprland (Wayland compositor)
- Python 3.10+
- [Ollama](https://ollama.ai) with a cleanup model (default: `qwen2.5:7b-instruct`)
- `faster-whisper` for local speech-to-text
- `evdev`, `sounddevice`, `wtype`, `wl-clipboard`

## Installation

```bash
# Clone and install deps
git clone https://github.com/Elixir-Piloting/voicetyper
cd voicetyper

# Create venv and install
python3 -m venv venv
./venv/bin/pip install faster-whisper sounddevice numpy requests evdev

# Make executable
cp voicetyper ~/.local/bin/
```

## Usage

```bash
voicetyper            # Start daemon (hotkey + web UI)
voicetyper --status   # Check if running
voicetyper --kill     # Stop daemon
```

Open http://localhost:8765 for the web UI.

## Config

`~/.config/voicetyper/config.json` — auto-created with defaults on first run.

## License

MIT
