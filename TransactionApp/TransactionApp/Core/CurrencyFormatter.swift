import Foundation

/// Formats transaction amounts with currency symbol.
enum CurrencyFormatter: Sendable {

    private static let cadFormatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.currencyCode = "CAD"
        f.locale = Locale(identifier: "en_CA")
        return f
    }()

    private static let usdFormatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.currencyCode = "USD"
        f.locale = Locale(identifier: "en_US")
        return f
    }()

    /// Returns a formatted string for the amount (e.g. "$200.20" for CAD).
    static func format(value: Decimal, currencyCode: String) -> String {
        let formatter: NumberFormatter
        switch currencyCode.uppercased() {
        case "CAD":
            formatter = cadFormatter
        case "USD":
            formatter = usdFormatter
        default:
            let f = NumberFormatter()
            f.numberStyle = .currency
            f.currencyCode = currencyCode
            f.locale = .current
            formatter = f
        }
        return formatter.string(from: value as NSDecimalNumber) ?? "\(currencyCode) \(value)"
    }
}
