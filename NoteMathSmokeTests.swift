import Foundation

@main struct NoteMathSmokeTests {
    static func main() {
        precondition(Note("A4")?.midi == 69)
        precondition(Note("C#3") == Note("C♯3"))
        precondition(Note("Bb1") == Note("B♭1"))
        precondition(Note("H3") == nil)
        precondition(abs(Note(midi: 69).frequency(a4: 440) - 440) < 1e-9)
        precondition(abs(Note(midi: 81).frequency(a4: 440) - 880) < 1e-9)
        precondition(PitchMath.nearestNote(frequency: 440, a4: 440).midi == 69)
        precondition(abs(PitchMath.semitones(from: 440, to: 880) - 12) < 1e-9)
        print("8 pitch-math checks passed.")
    }
}
