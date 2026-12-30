// LoopFollow
// RadioBatteryCondition.swift

import Foundation

/// Fires when the OrangeLink's battery is at or below the chosen percentage. Without a
/// reading the level is unknown and the alarm stays quiet.
struct RadioBatteryCondition: AlarmCondition {
    static let type: AlarmType = .radioBattery
    init() {}

    func evaluate(alarm: Alarm, data: AlarmData, now _: Date) -> Bool {
        guard let limit = alarm.threshold, let level = data.latestRadioBattery else { return false }

        return level <= limit
    }
}
