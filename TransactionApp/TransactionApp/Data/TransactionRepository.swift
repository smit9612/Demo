import Foundation

protocol TransactionRepositoryProtocol: Sendable {
    func fetchTransactions() async throws -> [Transaction]
}

/// Loads transactions from bundled JSON (no network).
final class TransactionRepository: TransactionRepositoryProtocol, Sendable {

    private let bundle: Bundle
    private let fileName: String
    private let fileExtension: String

    init(
        bundle: Bundle = .main,
        fileName: String = "transaction-list",
        fileExtension: String = "json"
    ) {
        self.bundle = bundle
        self.fileName = fileName
        self.fileExtension = fileExtension
    }

    func fetchTransactions() async throws -> [Transaction] {
        guard let url = bundle.url(forResource: fileName, withExtension: fileExtension) else {
            throw TransactionRepositoryError.fileNotFound
        }
        let data = try Data(contentsOf: url)
        let response = try JSONDecoder().decode(TransactionListResponse.self, from: data)
        return response.transactions
    }
}

enum TransactionRepositoryError: Error, Sendable {
    case fileNotFound
    case decodingFailed
}
