import SwiftUI

struct TransactionListView: View {

    @ObservedObject var store: TransactionListStore
    var onTransactionSelected: ((Transaction) -> Void)?

    var body: some View {
        NavigationStack {
            Group {
                if store.state.isLoading {
                    ProgressView("Loading…")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    List(store.state.transactions) { transaction in
                        TransactionRowView(transaction: transaction)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                Task { await store.send(.selectTransaction(transaction)) }
                                onTransactionSelected?(transaction)
                            }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Transactions")
            .task {
                await store.send(.loadTransactions)
            }
        }
    }
}

struct TransactionRowView: View {

    let transaction: Transaction

    private var amountColor: Color {
        switch transaction.transactionType {
        case .credit: return .green
        case .debit: return .red
        }
    }

    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        guard let date = formatter.date(from: transaction.postedDate) else {
            return transaction.postedDate
        }
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(alignment: .top) {
                Text(transaction.merchantName)
                    .font(.headline)
                Spacer(minLength: 8)
                Text(CurrencyFormatter.format(
                    value: transaction.amount.value,
                    currencyCode: transaction.amount.currency
                ))
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(amountColor)
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
            HStack(alignment: .top, spacing: 4) {
                if let desc = transaction.description, !desc.isEmpty {
                    Text(desc)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(" · ")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer(minLength: 8)
                Text(formattedDate)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    TransactionListView(store: TransactionListStore(repository: TransactionRepository()))
}
