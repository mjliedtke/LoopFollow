// LoopFollow
// SnoozerGridSlots.swift

import SwiftUI

/// The four metrics chosen in Settings → Live Activity → Grid Slots, with the home screen's values.
struct SnoozerGridSlots: View {
    @ObservedObject var infoManager: InfoManager
    @ObservedObject private var deltaText = Observable.shared.deltaText
    @ObservedObject private var predictionText = Observable.shared.predictionText

    private let slots = LAAppGroupSettings.slots()

    var body: some View {
        Grid(horizontalSpacing: 28, verticalSpacing: 10) {
            GridRow {
                metric(slots[0])
                metric(slots[1])
            }
            GridRow {
                metric(slots[2])
                metric(slots[3])
            }
        }
        .lineLimit(1)
        .minimumScaleFactor(0.5)
    }

    private func metric(_ slot: LiveActivitySlotOption) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 7) {
            Text(slot.gridLabel)
                .font(.system(size: 23, weight: .semibold))
                .foregroundColor(.white.opacity(0.5))
            Text(value(for: slot))
                .font(.system(size: 32, weight: .medium))
                .foregroundColor(.white.opacity(0.9))
        }
        .opacity(slot == .none ? 0 : 1)
    }

    private func value(for slot: LiveActivitySlotOption) -> String {
        let value = switch slot {
        case .delta: deltaText.value
        case .projectedBG: predictionText.value
        // Every other metric has a row of the same name in the info table.
        default: infoManager.tableData.first { $0.name == slot.displayName }?.value ?? ""
        }
        return value.isEmpty ? "—" : value
    }
}
