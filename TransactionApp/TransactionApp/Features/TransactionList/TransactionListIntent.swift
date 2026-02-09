import Foundation

/// User and system intents for the transaction list (MVI Intent).
enum TransactionListIntent: Sendable {
    case loadTransactions
    case setTransactions([Transaction])
    case setLoading(Bool)
    case selectTransaction(Transaction)
    case clearSelection
}
