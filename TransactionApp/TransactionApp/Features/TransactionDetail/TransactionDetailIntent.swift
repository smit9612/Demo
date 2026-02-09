import Foundation

/// User intents for the transaction detail (MVI Intent).
enum TransactionDetailIntent: Sendable {
    case toggleTooltip
    case close
}
