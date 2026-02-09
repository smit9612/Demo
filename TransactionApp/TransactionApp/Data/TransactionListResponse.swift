import Foundation

/// DTO for decoding transaction-list.json root.
struct TransactionListResponse: Codable {
    let transactions: [Transaction]
}
