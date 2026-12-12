class Solution {
    func maximizeSweetness(_ sweetness: [Int], _ k: Int) -> Int {
        let people = k + 1
        var low = sweetness.min()!
        var high = sweetness.reduce(0, +) / people
        while low < high {
            let mid = (low + high + 1) / 2
            var cuts = 0
            var sum = 0
            for s in sweetness {
                sum += s
                if sum >= mid {
                    cuts += 1
                    sum = 0
                }
            }
            if cuts >= people {
                low = mid
            } else {
                high = mid - 1
            }
        }
        return low
    }
}
