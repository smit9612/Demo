import Foundation

/// Immutable state for the transaction list screen (MVI Model).
struct TransactionListState: Equatable, Sendable {
    var transactions: [Transaction]
    var isLoading: Bool
    var selectedTransaction: Transaction?

    static let initial = TransactionListState(
        transactions: [],
        isLoading: false,
        selectedTransaction: nil
    )
}
