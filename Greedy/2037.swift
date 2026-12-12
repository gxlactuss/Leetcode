class Solution {
    func minMovesToSeat(_ seats: [Int], _ students: [Int]) -> Int {
        var total = 0
        for (a, b) in zip(seats.sorted(), students.sorted()) {
            total += abs(a - b)
        }
        return total
    }
}
