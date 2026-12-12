class Solution {
    func countStudents(_ students: [Int], _ sandwiches: [Int]) -> Int {
        var count = [0, 0]
        for s in students { count[s] += 1 }
        for (i, sandwich) in sandwiches.enumerated() {
            if count[sandwich] == 0 { return sandwiches.count - i }
            count[sandwich] -= 1
        }
        return 0
    }
}
