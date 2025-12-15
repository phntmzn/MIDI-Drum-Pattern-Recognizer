import Foundation
import CoreMIDI

/// MIDIManager
/// Handles MIDI input for the Drum Pattern Recognizer
final class MIDIManager {

    private var midiClient = MIDIClientRef()
    private var inputPort = MIDIPortRef()
    var onDrumHit: ((UInt8, UInt8, UInt8) -> Void)? // note, velocity, channel

    init(clientName: String = "MIDIDrumRecognizerClient") {
        MIDIClientCreate(clientName as CFString, nil, nil, &midiClient)
        MIDIInputPortCreate(midiClient, "InputPort" as CFString, midiReadCallback, Unmanaged.passUnretained(self).toOpaque(), &inputPort)

        let sourceCount = MIDIGetNumberOfSources()
        for i in 0..<sourceCount {
            let src = MIDIGetSource(i)
            MIDIPortConnectSource(inputPort, src, nil)
        }
    }

    private let midiReadCallback: MIDIReadProc = { packetList, refCon, _ in
        guard let refCon else { return }
        let manager = Unmanaged<MIDIManager>.fromOpaque(refCon).takeUnretainedValue()
        var packet = packetList.pointee.packet
        for _ in 0..<packetList.pointee.numPackets {
            let note = packet.data.1
            let velocity = packet.data.2
            let channel = packet.data.0 & 0x0F

            manager.onDrumHit?(note, velocity, channel)

            packet = MIDIPacketNext(&packet).pointee
        }
    }
}
