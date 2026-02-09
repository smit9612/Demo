import Foundation

/// Immutable state for the transaction detail screen (MVI Model).
struct TransactionDetailState: Equatable, Sendable {
    let transaction: Transaction
    var isTooltipExpanded: Bool

    static func initial(transaction: Transaction) -> TransactionDetailState {
        TransactionDetailState(transaction: transaction, isTooltipExpanded: false)
    }
}
