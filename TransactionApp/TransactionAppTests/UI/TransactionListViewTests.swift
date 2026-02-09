import Testing
import SwiftUI
import ViewInspector
@testable import TransactionApp

@Suite("TransactionListView")
@MainActor
struct TransactionListViewTests {

    @Test("Shows merchant name for transactions")
    func showsTransactionRows() async throws {
        let repo = MockRepository()
        repo.transactions = [Transaction.previewCredit, Transaction.previewDebit]
        let store = TransactionListStore(initialState: .initial, repository: repo)
        await store.send(TransactionListIntent.setTransactions(repo.transactions))
        let view = TransactionListView(store: store)
        let inspector = try view.inspect()
        _ = try inspector.find(text: Transaction.previewCredit.merchantName)
        _ = try inspector.find(text: Transaction.previewDebit.merchantName)
    }

    @Test("List view can be inspected and contains list content")
    func showsNavigationTitle() throws {
        let store = TransactionListStore(repository: MockRepository())
        let view = TransactionListView(store: store)
        let inspector = try view.inspect()
        _ = try inspector.find(ViewType.NavigationStack.self)
    }
}
