import Testing
import SwiftUI
import ViewInspector
@testable import TransactionApp

@Suite("TransactionDetailView")
@MainActor
struct TransactionDetailViewTests {

    @Test("Shows Credit transaction title for CREDIT type")
    func showsCreditTitle() throws {
        let store = TransactionDetailStore(transaction: .previewCredit)
        let view = TransactionDetailView(store: store)
        let inspector = try view.inspect()
        _ = try inspector.find(text: "Credit transaction")
    }

    @Test("Shows Debit transaction title for DEBIT type")
    func showsDebitTitle() throws {
        let store = TransactionDetailStore(transaction: .previewDebit)
        let view = TransactionDetailView(store: store)
        let inspector = try view.inspect()
        _ = try inspector.find(text: "Debit transaction")
    }

    @Test("Detail view can be inspected and has navigation")
    func showsTransactionDetails() throws {
        let store = TransactionDetailStore(transaction: .previewCredit)
        let view = TransactionDetailView(store: store)
        let inspector = try view.inspect()
        _ = try inspector.find(ViewType.NavigationStack.self)
    }

    @Test("Tooltip expands when toggle intent is sent")
    func showMoreTogglesTooltip() throws {
        let store = TransactionDetailStore(transaction: .previewCredit)
        let view = TransactionDetailView(store: store)
        _ = try view.inspect()
        #expect(store.state.isTooltipExpanded == false)
        store.send(.toggleTooltip)
        #expect(store.state.isTooltipExpanded == true)
    }

    @Test("Close button exists and is tappable")
    func closeButtonExists() throws {
        let store = TransactionDetailStore(transaction: .previewCredit)
        let view = TransactionDetailView(store: store)
        let inspector = try view.inspect()
        let closeButton = try inspector.find(button: "Close")
        try closeButton.tap()
    }
}
