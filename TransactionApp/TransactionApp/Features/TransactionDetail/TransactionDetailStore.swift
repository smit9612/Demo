import Foundation

@MainActor
final class TransactionDetailStore: ObservableObject {

    @Published private(set) var state: TransactionDetailState
    var onClose: (() -> Void)?

    init(transaction: Transaction, onClose: (() -> Void)? = nil) {
        self.state = .initial(transaction: transaction)
        self.onClose = onClose
    }

    func send(_ intent: TransactionDetailIntent) {
        switch intent {
        case .toggleTooltip:
            state = TransactionDetailState(
                transaction: state.transaction,
                isTooltipExpanded: !state.isTooltipExpanded
            )
        case .close:
            onClose?()
        }
    }
}
