# jarvis-danny

A local "Jarvis"-style assistant for Danny with Paul Bettany's JARVIS voice:

- 🎤 **Always-listening** with "Jarvis" wake word
- 🗣️ **JARVIS voice** (Paul Bettany MCU) via RVC
- 🧠 Uses a local LLM (Ollama / LocalAI)
- 🌐 HTTP API (`/ask`) via FastAPI
- 🔌 Pluggable skills (lights, system commands, info)

## Quickstart

```bash
cd jarvis-danny
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env             # edit with your settings
```

## Always-Listening Assistant

Say "Jarvis" followed by your command - no API keys needed!

```bash
# Start the assistant (uses Whisper for wake word detection)
PYTHONPATH=src python -m jarvis_danny.assistant
```

### Follow-up Mode

Jarvis listens for follow-up responses after each reply, so you can have a natural conversation:

```
You: "Jarvis, what time is it?"
Jarvis: "It's 3:45 PM."
You: "And what's the weather like?"      ← No wake word needed!
Jarvis: "Currently sunny and 72 degrees."
You: "Thanks!"
Jarvis: "Alright, let me know if you need anything else."
```

Say "thanks", "that's all", or "goodbye" to end the conversation.

**Examples:**
- "Jarvis, what time is it?"
- "Jarvis, turn on the lights"
- "Jarvis, set volume to 50"
- "Jarvis, how's the weather?"

## Voice CLI (Manual Mode)

```bash
PYTHONPATH=src python -m jarvis_danny.audio.voice_cli
```

## Apple Music Control

Control Apple Music with voice commands:

- "Jarvis, play some music"
- "Jarvis, play Bohemian Rhapsody"
- "Jarvis, play something by Drake"
- "Jarvis, pause the music"
- "Jarvis, next song" / "skip"
- "Jarvis, what's playing?"
- "Jarvis, shuffle on"

## Philips Hue Lights

Control your Hue lights with voice commands:

- "Jarvis, turn off the lights"
- "Jarvis, turn on the living room lights"
- "Jarvis, dim the bedroom lights to 50%"
- "Jarvis, set the lights to blue"
- "Jarvis, what's the status of the lights?"

Your Hue bridge IP is auto-configured: `192.168.1.76`

## HTTP Server

```bash
python -m jarvis_danny.server
# POST http://localhost:8000/ask with {"text": "your question"}
```
# Therealdk8890
# Therealdk8890
