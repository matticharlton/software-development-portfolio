import Foundation

/// A note in twelve-tone equal temperament, identified by its MIDI number (A4 = 69).
public struct Note: Hashable, Codable, Sendable {
    public let midi: Int

    public init(midi: Int) { self.midi = midi }

    /// Parses names such as "E2", "C#3", "C♯3", "Bb1", "B♭1".
    public init?(_ text: String) {
        let names: [String: Int] = ["C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11]
        var chars = Array(text.trimmingCharacters(in: .whitespaces))
        guard let first = chars.first, let base = names[String(first).uppercased()] else { return nil }
        chars.removeFirst()
        var pc = base
        if let acc = chars.first {
            if acc == "#" || acc == "♯" { pc += 1; chars.removeFirst() }
            else if acc == "b" || acc == "♭" { pc -= 1; chars.removeFirst() }
        }
        guard let octave = Int(String(chars)) else { return nil }
        self.midi = (octave + 1) * 12 + pc
    }

    public var pitchClass: Int { ((midi % 12) + 12) % 12 }
    public var octave: Int { Int((Double(midi) / 12.0).rounded(.down)) - 1 }
    /// Letter with sharp sign, e.g. "C♯".
    public var letter: String { PitchMath.sharpNames[pitchClass] }
    /// Letter with a flat sign where the note is black-key and `flats` is set, e.g. "E♭".
    public func letter(flats: Bool) -> String { flats ? PitchMath.flatNames[pitchClass] : letter }
    /// Letter and octave, e.g. "A2".
    public var displayName: String { letter + String(octave) }

    public func frequency(a4: Double) -> Double {
        a4 * pow(2.0, Double(midi - 69) / 12.0)
    }
}

/// Lower pitch first.
extension Note: Comparable {
    public static func < (a: Note, b: Note) -> Bool { a.midi < b.midi }
}

public enum PitchMath {
    public static let sharpNames = ["C", "C♯", "D", "D♯", "E", "F", "F♯", "G", "G♯", "A", "A♯", "B"]
    public static let flatNames = ["C", "D♭", "D", "E♭", "E", "F", "G♭", "G", "A♭", "A", "B♭", "B"]

    /// Fractional MIDI number of a frequency.
    public static func midiValue(frequency: Double, a4: Double) -> Double {
        69.0 + 12.0 * log2(frequency / a4)
    }

    /// Signed distance in semitones from `target` up to `frequency`.
    public static func semitones(from target: Double, to frequency: Double) -> Double {
        12.0 * log2(frequency / target)
    }

    public static func nearestNote(frequency: Double, a4: Double) -> Note {
        Note(midi: Int(midiValue(frequency: frequency, a4: a4).rounded()))
    }
}
