import SwiftUI

private let tooltipShortText = "Transactions are processed Monday to Friday (excluding holidays)."
private let tooltipExpandedSuffix = " Transactions made before 8:30 pm ET Monday to Friday (excluding holidays) will show up in your account the same day."

private let tooltipLinkURL = URL(string: "transactionapp://toggle-tooltip")!

struct TransactionDetailView: View {

    @ObservedObject var store: TransactionDetailStore

    var body: some View {
        NavigationStack {
            ScrollView {
                CardBase(cardBaseType: .elevated(.low), cornerRadius: StyleGuide.Size.dp8) {
                    VStack(alignment: .leading, spacing: 20) {
                        statusSection
                        fromSection
                        amountSection
                        tooltipSection
                        closeButton
                    }
                    .padding()
                }
            }
            .navigationTitle("Transaction Details")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var statusSection: some View {
        let t = store.state.transaction
        let isCredit = t.transactionType == .credit
        return VStack(spacing: 8) {
            Image("success-icon")
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 44, height: 44)
                .foregroundStyle(isCredit ? Color.green : Color.red)
            Text(isCredit ? "Credit transaction" : "Debit transaction")
                .font(.title2.bold())
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }

    private var fromSection: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("From")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text(store.state.transaction.fromAccountDisplay)
                .font(.body)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 8)
    }

    private var amountSection: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Amount")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text(CurrencyFormatter.format(
                value: store.state.transaction.amount.value,
                currencyCode: store.state.transaction.amount.currency
            ))
            .font(.title2.bold())
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 8)
    }

    private var tooltipSection: some View {
        let expanded = store.state.isTooltipExpanded
        let message = expanded
            ? (tooltipShortText + tooltipExpandedSuffix)
            : tooltipShortText
        let linkText = expanded ? "Show less" : "Show more"
        var messageAttr = AttributedString(message)
        messageAttr.foregroundColor = Color(.darkGray)
        var linkAttr = AttributedString(" " + linkText)
        linkAttr.foregroundColor = .tooltipLinkBlue
        linkAttr.link = tooltipLinkURL
        let fullAttr = messageAttr + linkAttr
        return CardBase(cardBaseType: .elevated(.medium), cornerRadius: StyleGuide.Size.dp8) {
            HStack(alignment: .top, spacing: 8) {
                Image("buddy-tip-icon")
                    .renderingMode(.template)
                    .foregroundStyle(.secondary)
                Text(fullAttr)
                    .font(.subheadline)
                    .environment(\.openURL, OpenURLAction { url in
                        if url == tooltipLinkURL {
                            store.send(.toggleTooltip)
                            return .handled
                        }
                        return .systemAction(url)
                    })
            }
            .padding()
        }
        .padding(.vertical, 8)
    }

    private var closeButton: some View {
        Button("Close") {
            store.send(.close)
        }
        .font(.headline)
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.red)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(.top, 8)
    }
}

#Preview("Credit") {
    TransactionDetailView(store: TransactionDetailStore(transaction: .previewCredit))
}

#Preview("Debit") {
    TransactionDetailView(store: TransactionDetailStore(transaction: .previewDebit))
}
