class Cashier {
    private let n: Int
    private let discount: Int
    private let priceOf: [Int: Int]
    private var customers = 0

    init(_ n: Int, _ discount: Int, _ products: [Int], _ prices: [Int]) {
        self.n = n
        self.discount = discount
        self.priceOf = Dictionary(uniqueKeysWithValues: zip(products, prices))
    }

    func getBill(_ product: [Int], _ amount: [Int]) -> Double {
        customers += 1
        let bill = zip(product, amount).reduce(0) { $0 + priceOf[$1.0]! * $1.1 }
        let off = customers % n == 0 ? discount : 0
        return Double(bill * (100 - off)) / 100
    }
}
