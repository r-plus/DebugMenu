import UIKit

public protocol DebugItem {
    var debugItemTitle: String { get }
    var action: DebugItemAction { get }
}

public enum DebugItemAction {
    case didSelect(
        operation: @MainActor (_ controller: UIViewController) async -> DebugMenuResult
    )
    case execute(_ operation: @MainActor () async -> DebugMenuResult)
    case toggle(
        current: () -> Bool,
        operation: @MainActor (_ isOn: Bool) async -> DebugMenuResult
    )
    case slider(
        current: () -> Double,
        valueLabelText: (Double) -> String,
        range: ClosedRange<Double>,
        operation: @MainActor (_ value: Double) async -> DebugMenuResult
    )
}
