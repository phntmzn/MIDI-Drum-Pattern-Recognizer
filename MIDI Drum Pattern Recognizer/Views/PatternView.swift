import SwiftUI

struct PatternView: View {

    @State private var detectedPattern: String = "No pattern detected"
    private let midiManager = MIDIManager()
    private let patternModel = PatternModel(modelName: "DrumPatternModel")

    var body: some View {
        VStack(spacing: 20) {
            Text("MIDI Drum Pattern Recognizer")
                .font(.largeTitle)
                .bold()
                .padding()

            Text("Detected Pattern: \(detectedPattern)")
                .font(.title2)
                .padding()

            Spacer()
        }
        .onAppear {
            midiManager.onDrumHit = { note, velocity, channel in
                detectedPattern = patternModel.predictPattern(from: [note]) ?? "Unknown Pattern"
            }
        }
    }
}

struct PatternView_Previews: PreviewProvider {
    static var previews: some View {
        PatternView()
    }
}
