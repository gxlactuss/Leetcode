class Solution {
    func maxBoxesInWarehouse(_ boxes: [Int], _ warehouse: [Int]) -> Int {
        var heights = warehouse
        for i in 1..<heights.count {
            heights[i] = min(heights[i], heights[i - 1])
        }
        let sorted = boxes.sorted()
        var count = 0
        var box = 0
        var room = heights.count - 1
        while room >= 0 && box < sorted.count {
            if sorted[box] <= heights[room] {
                count += 1
                box += 1
            }
            room -= 1
        }
        return count
    }
}
