import SwiftUI

@main
struct TransactionListApp: App {

    @State private var selectedTransaction: Transaction?
    private let listStore: TransactionListStore

    init() {
        listStore = TransactionListStore(repository: TransactionRepository())
    }

    var body: some Scene {
        WindowGroup {
            TransactionListView(store: listStore) { transaction in
                selectedTransaction = transaction
            }
            .sheet(item: $selectedTransaction) { transaction in
                let detailStore = TransactionDetailStore(transaction: transaction) {
                    selectedTransaction = nil
                }
                TransactionDetailView(store: detailStore)
            }
        }
    }
}

// Binding<Transaction?> for sheet(item:) requires Transaction: Identifiable (already is)
extension Transaction: Hashable {
    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
