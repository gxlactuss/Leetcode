class Solution {
    func toggleLightBulbs(_ bulbs: [Int]) -> [Int] {
        var isOn = [Bool](repeating: false, count: 101)
        for bulb in bulbs {
            isOn[bulb].toggle()
        }
        return (1...100).filter { isOn[$0] }
    }
}
