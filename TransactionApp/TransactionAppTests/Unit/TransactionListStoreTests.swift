import Testing
@testable import TransactionApp

final class MockRepository: TransactionRepositoryProtocol, @unchecked Sendable {
    var transactions: [Transaction] = []
    func fetchTransactions() async throws -> [Transaction] { transactions }
}

@Suite("TransactionListStore")
@MainActor
struct TransactionListStoreTests {

    @Test("Initial state is empty")
    func initialState() {
        let repo = MockRepository()
        let store = TransactionListStore(repository: repo)
        #expect(store.state.transactions.isEmpty)
        #expect(store.state.isLoading == false)
        #expect(store.state.selectedTransaction == nil)
    }

    @Test("Load transactions updates state")
    func loadTransactions() async {
        let t = Transaction.previewCredit
        let repo = MockRepository()
        repo.transactions = [t]
        let store = TransactionListStore(repository: repo)
        await store.send(.loadTransactions)
        #expect(store.state.transactions.count == 1)
        #expect(store.state.transactions.first?.id == t.id)
    }

    @Test("Select transaction updates state")
    func selectTransaction() async {
        let repo = MockRepository()
        let store = TransactionListStore(repository: repo)
        await store.send(.selectTransaction(.previewCredit))
        #expect(store.state.selectedTransaction?.id == Transaction.previewCredit.id)
        await store.send(.clearSelection)
        #expect(store.state.selectedTransaction == nil)
    }
}
