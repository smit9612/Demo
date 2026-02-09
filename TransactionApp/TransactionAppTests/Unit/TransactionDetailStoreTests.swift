import Testing
@testable import TransactionApp

@Suite("TransactionDetailStore")
@MainActor
struct TransactionDetailStoreTests {

    @Test("Initial state has transaction and collapsed tooltip")
    func initialState() {
        let store = TransactionDetailStore(transaction: .previewCredit)
        #expect(store.state.transaction.id == Transaction.previewCredit.id)
        #expect(store.state.isTooltipExpanded == false)
    }

    @Test("Toggle tooltip expands and collapses")
    func toggleTooltip() {
        let store = TransactionDetailStore(transaction: .previewCredit)
        store.send(.toggleTooltip)
        #expect(store.state.isTooltipExpanded == true)
        store.send(.toggleTooltip)
        #expect(store.state.isTooltipExpanded == false)
    }

    @Test("Close invokes callback")
    func closeCallback() {
        var closed = false
        let store = TransactionDetailStore(transaction: .previewCredit) { closed = true }
        store.send(.close)
        #expect(closed == true)
    }
}
