import Testing
@testable import TransactionApp

@Suite("TransactionRepository")
struct TransactionRepositoryTests {

    @Test("Decodes transactions from bundled JSON")
    func decodeFromBundle() async throws {
        let repo = TransactionRepository(bundle: .main, fileName: "transaction-list", fileExtension: "json")
        let list = try await repo.fetchTransactions()
        #expect(list.isEmpty == false)
        let first = try #require(list.first)
        #expect(first.merchantName == "Mb - Cash Advance To - 1785")
        #expect(first.transactionType == .debit)
        #expect(first.amount.currency == "CAD")
        #expect(first.amount.value == 200.20)
    }

    @Test("Throws when file not found")
    func fileNotFound() async {
        let repo = TransactionRepository(bundle: .main, fileName: "nonexistent", fileExtension: "json")
        do {
            _ = try await repo.fetchTransactions()
            #expect(Bool(false), "Expected throw")
        } catch {
            #expect(error is TransactionRepositoryError)
        }
    }
}
