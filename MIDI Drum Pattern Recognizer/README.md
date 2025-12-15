

# MIDI Drum Pattern Recognizer

A Swift-based application that listens to incoming MIDI drum data and uses machine learning to recognize and classify drum patterns in real time.

---

## Features

- Real-time MIDI input via CoreMIDI
- Detects drum hits from pads, keyboards, or drum machines
- Machine learning–based drum pattern recognition (CoreML-ready)
- SwiftUI interface displaying detected patterns
- Modular architecture for MIDI, ML, and UI layers

---

## Project Structure

```
MIDI Drum Pattern Recognizer/
├── MIDI/
│   └── MIDIManager.swift        # Handles incoming MIDI drum events
├── ML/
│   └── PatternModel.swift       # CoreML-based drum pattern recognition logic
├── Views/
│   └── PatternView.swift        # SwiftUI view displaying detected patterns
└── README.md
```

---

## How It Works

1. **MIDIManager** listens for incoming MIDI Note On events
2. Drum notes are forwarded to the **PatternModel**
3. The ML model analyzes note sequences
4. The recognized pattern is displayed in the UI

---

## Usage

### Initialize MIDI Input
```swift
let midiManager = MIDIManager()
midiManager.onDrumHit = { note, velocity, channel in
    print("Drum hit: \(note)")
}
```

### Predict a Drum Pattern
```swift
let model = PatternModel(modelName: "DrumPatternModel")
let pattern = model.predictPattern(from: [36, 38, 42])
print(pattern ?? "Unknown")
```

### SwiftUI Interface
```swift
PatternView() // Displays detected drum pattern in real time
```

---

## Supported Drum Notes (Example)

| MIDI Note | Drum |
|---------:|------|
| 36 | Kick |
| 38 | Snare |
| 42 | Hi-Hat Closed |
| 46 | Hi-Hat Open |

---

## Roadmap

- Train and integrate a real CoreML drum classification model
- Pattern confidence scoring
- Visual timeline of detected hits
- Export recognized patterns to MIDI clips

---

## License

MIT License

Analyze and recognize drum grooves in real time using MIDI and machine learning.