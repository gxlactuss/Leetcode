class Solution {
    func findCenter(_ edges: [[Int]]) -> Int {
        let first = edges[0]
        return edges[1].contains(first[0]) ? first[0] : first[1]
    }
}
