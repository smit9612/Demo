import Testing
@testable import TransactionApp

@Suite("CurrencyFormatter")
struct CurrencyFormatterTests {

    @Test("Formats CAD amount")
    func formatCAD() {
        let result = CurrencyFormatter.format(value: 200.20, currencyCode: "CAD")
        #expect(result.contains("200"))
        #expect(result.contains("20") || result.contains("2"))
        #expect(result.contains("$") || result.contains("CA$"))
    }

    @Test("Formats USD amount")
    func formatUSD() {
        let result = CurrencyFormatter.format(value: 99.99, currencyCode: "USD")
        #expect(result.contains("99"))
        #expect(result.contains("$") || result.contains("US$"))
    }

    @Test("Formats zero")
    func formatZero() {
        let result = CurrencyFormatter.format(value: 0, currencyCode: "CAD")
        #expect(result.isEmpty == false)
    }
}
