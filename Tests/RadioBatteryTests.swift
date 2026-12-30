// LoopFollow
// RadioBatteryTests.swift

import Foundation
@testable import LoopFollow
import Testing

struct RadioBatteryTests {
    private func fires(at level: Double?) -> Bool {
        var alarm = Alarm(type: .radioBattery)
        alarm.threshold = 20
        var data = AlarmData.withBattery(5) // the phone's battery, which must not matter
        data.latestRadioBattery = level
        return RadioBatteryCondition().evaluate(alarm: alarm, data: data, now: .init())
    }

    @Test("#fires at or below the limit; 0 is a real reading")
    func firesWhenLow() {
        #expect(fires(at: 20))
        #expect(fires(at: 0))
        #expect(!fires(at: 21))
    }

    @Test("#does NOT fire without a reading")
    func quietWhenUnknown() {
        #expect(!fires(at: nil))
    }

    @Test("Loop record yields the level, and none when it is left out")
    func parsesRecord() throws {
        func level(_ loop: String) throws -> Double? {
            let record = try #require(JSONSerialization.jsonObject(with: Data(#"{"loop": \#(loop)}"#.utf8)) as? [String: Any])
            return try #require(DeviceStatusHistoryParser.parse(record)).sample.radioBattery
        }
        let time = #""timestamp": "2026-12-30T10:00:05Z""#
        #expect(try level(#"{\#(time), "testingDetails": {"remoteCommands": ["meal"], "radioBattery": 72}}"#) == 72)
        #expect(try level(#"{\#(time), "testingDetails": {"radioBattery": 0}}"#) == 0)
        #expect(try level(#"{\#(time), "testingDetails": {"remoteCommands": ["meal"]}}"#) == nil)
        #expect(try level("{\(time)}") == nil)
    }
}
