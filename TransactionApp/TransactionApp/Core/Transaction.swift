import Foundation

struct Transaction: Identifiable, Equatable, Sendable {
    let id: String
    let transactionType: TransactionType
    let merchantName: String
    let description: String?
    let amount: TransactionAmount
    let postedDate: String
    let fromAccount: String
    let fromCardNumber: String

    enum TransactionType: String, Codable, Sendable {
        case credit = "CREDIT"
        case debit = "DEBIT"
    }

    struct TransactionAmount: Equatable, Sendable {
        let value: Decimal
        let currency: String

        init(value: Decimal, currency: String) {
            self.value = value
            self.currency = currency
        }
    }

    var fromAccountDisplay: String {
        let suffix = fromCardNumber.count >= 4
            ? String(fromCardNumber.suffix(4))
            : fromCardNumber
        return "\(fromAccount) (\(suffix))"
    }

    init(
        id: String,
        transactionType: TransactionType,
        merchantName: String,
        description: String?,
        amount: TransactionAmount,
        postedDate: String,
        fromAccount: String,
        fromCardNumber: String
    ) {
        self.id = id
        self.transactionType = transactionType
        self.merchantName = merchantName
        self.description = description
        self.amount = amount
        self.postedDate = postedDate
        self.fromAccount = fromAccount
        self.fromCardNumber = fromCardNumber
    }
}

// MARK: - Codable (for JSON decoding)

extension Transaction: Codable {
    enum CodingKeys: String, CodingKey {
        case key
        case transactionType = "transaction_type"
        case merchantName = "merchant_name"
        case description
        case amount
        case postedDate = "posted_date"
        case fromAccount = "from_account"
        case fromCardNumber = "from_card_number"
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .key)
        transactionType = try c.decode(TransactionType.self, forKey: .transactionType)
        merchantName = try c.decode(String.self, forKey: .merchantName)
        description = try c.decodeIfPresent(String.self, forKey: .description)
        amount = try c.decode(TransactionAmount.self, forKey: .amount)
        postedDate = try c.decode(String.self, forKey: .postedDate)
        fromAccount = try c.decode(String.self, forKey: .fromAccount)
        fromCardNumber = try c.decode(String.self, forKey: .fromCardNumber)
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(id, forKey: .key)
        try c.encode(transactionType, forKey: .transactionType)
        try c.encode(merchantName, forKey: .merchantName)
        try c.encodeIfPresent(description, forKey: .description)
        try c.encode(amount, forKey: .amount)
        try c.encode(postedDate, forKey: .postedDate)
        try c.encode(fromAccount, forKey: .fromAccount)
        try c.encode(fromCardNumber, forKey: .fromCardNumber)
    }
}

extension Transaction {
    static let previewCredit = Transaction(
        id: "preview-credit",
        transactionType: .credit,
        merchantName: "Payment-thank You Scotiabank",
        description: "Payment (Scotiabank)",
        amount: .init(value: 200.20, currency: "CAD"),
        postedDate: "2021-03-30",
        fromAccount: "Momentum Regular Visa",
        fromCardNumber: "4537350001688004"
    )
    static let previewDebit = Transaction(
        id: "preview-debit",
        transactionType: .debit,
        merchantName: "Mb - Cash Advance To - 1785",
        description: "Bill payment",
        amount: .init(value: 200.20, currency: "CAD"),
        postedDate: "2021-05-31",
        fromAccount: "Momentum Regular Visa",
        fromCardNumber: "4537350001688012"
    )
}

extension Transaction.TransactionAmount: Codable {
    enum CodingKeys: String, CodingKey {
        case value
        case currency
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let doubleValue = try c.decode(Double.self, forKey: .value)
        value = Decimal(doubleValue)
        currency = try c.decode(String.self, forKey: .currency)
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(NSDecimalNumber(decimal: value).doubleValue, forKey: .value)
        try c.encode(currency, forKey: .currency)
    }
}
