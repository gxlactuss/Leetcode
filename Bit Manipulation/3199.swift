class Solution {
    func tripletCount(_ a: [Int], _ b: [Int], _ c: [Int]) -> Int {
        var count = 0
        for x in a {
            for y in b {
                let xy = x ^ y
                for z in c where (xy ^ z).nonzeroBitCount % 2 == 0 {
                    count += 1
                }
            }
        }
        return count
    }
}
