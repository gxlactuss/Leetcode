class Solution {
    func getFinalState(_ nums: [Int], _ k: Int, _ multiplier: Int) -> [Int] {
        if multiplier == 1 { return nums }
        let mod = 1_000_000_007
        let n = nums.count
        let largest = nums.max()!
        var heap = Heap<(value: Int, index: Int)> { $0 < $1 }
        for (i, value) in nums.enumerated() {
            heap.push((value, i))
        }
        var k = k
        while k > 0, let smallest = heap.top, smallest.value < largest {
            heap.pop()
            heap.push((smallest.value * multiplier, smallest.index))
            k -= 1
        }
        var result = nums
        for rank in 0..<n {
            let item = heap.pop()!
            let times = k / n + (rank < k % n ? 1 : 0)
            result[item.index] = item.value % mod * power(multiplier, times, mod) % mod
        }
        return result
    }

    func power(_ base: Int, _ exponent: Int, _ mod: Int) -> Int {
        var base = base % mod
        var exponent = exponent
        var result = 1
        while exponent > 0 {
            if exponent & 1 == 1 {
                result = result * base % mod
            }
            base = base * base % mod
            exponent >>= 1
        }
        return result
    }
}

struct Heap<T> {
    private var items = [T]()
    private let areSorted: (T, T) -> Bool

    init(_ areSorted: @escaping (T, T) -> Bool) {
        self.areSorted = areSorted
    }

    var count: Int { items.count }
    var isEmpty: Bool { items.isEmpty }
    var top: T? { items.first }

    mutating func push(_ item: T) {
        items.append(item)
        var i = items.count - 1
        while i > 0 {
            let parent = (i - 1) / 2
            if !areSorted(items[i], items[parent]) { break }
            items.swapAt(i, parent)
            i = parent
        }
    }

    @discardableResult
    mutating func pop() -> T? {
        guard !items.isEmpty else { return nil }
        items.swapAt(0, items.count - 1)
        let item = items.removeLast()
        var i = 0
        while true {
            let left = 2 * i + 1
            let right = left + 1
            var best = i
            if left < items.count && areSorted(items[left], items[best]) { best = left }
            if right < items.count && areSorted(items[right], items[best]) { best = right }
            if best == i { break }
            items.swapAt(i, best)
            i = best
        }
        return item
    }
}
