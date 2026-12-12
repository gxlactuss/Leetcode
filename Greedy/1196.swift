class Solution {
    func maxNumberOfApples(_ weight: [Int]) -> Int {
        var total = 0, count = 0
        for w in weight.sorted() {
            if total + w > 5000 { break }
            total += w
            count += 1
        }
        return count
    }
}
