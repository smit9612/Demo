import Foundation

@MainActor
final class TransactionListStore: ObservableObject {

    @Published private(set) var state: TransactionListState
    private let repository: TransactionRepositoryProtocol

    init(
        initialState: TransactionListState = .initial,
        repository: TransactionRepositoryProtocol
    ) {
        self.state = initialState
        self.repository = repository
    }

    func send(_ intent: TransactionListIntent) async {
        switch intent {
        case .loadTransactions:
            state = TransactionListState(
                transactions: state.transactions,
                isLoading: true,
                selectedTransaction: state.selectedTransaction
            )
            do {
                let list = try await repository.fetchTransactions()
                await send(.setTransactions(list))
            } catch {
                state = TransactionListState(
                    transactions: state.transactions,
                    isLoading: false,
                    selectedTransaction: state.selectedTransaction
                )
            }
            await send(.setLoading(false))

        case .setTransactions(let list):
            state = TransactionListState(
                transactions: list,
                isLoading: state.isLoading,
                selectedTransaction: state.selectedTransaction
            )

        case .setLoading(let loading):
            state = TransactionListState(
                transactions: state.transactions,
                isLoading: loading,
                selectedTransaction: state.selectedTransaction
            )

        case .selectTransaction(let transaction):
            state = TransactionListState(
                transactions: state.transactions,
                isLoading: state.isLoading,
                selectedTransaction: transaction
            )

        case .clearSelection:
            state = TransactionListState(
                transactions: state.transactions,
                isLoading: state.isLoading,
                selectedTransaction: nil
            )
        }
    }
}
