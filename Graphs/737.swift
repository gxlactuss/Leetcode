class Solution {
    func areSentencesSimilarTwo(_ sentence1: [String], _ sentence2: [String], _ similarPairs: [[String]]) -> Bool {
        if sentence1.count != sentence2.count { return false }
        var ids = [String: Int]()
        var parent = [Int]()
        func id(_ word: String) -> Int {
            if let existing = ids[word] { return existing }
            ids[word] = parent.count
            parent.append(parent.count)
            return parent.count - 1
        }
        func find(_ x: Int) -> Int {
            var x = x
            while parent[x] != x {
                parent[x] = parent[parent[x]]
                x = parent[x]
            }
            return x
        }
        for pair in similarPairs {
            let a = find(id(pair[0]))
            let b = find(id(pair[1]))
            if a != b { parent[a] = b }
        }
        for i in 0..<sentence1.count {
            if sentence1[i] == sentence2[i] { continue }
            guard let a = ids[sentence1[i]], let b = ids[sentence2[i]] else { return false }
            if find(a) != find(b) { return false }
        }
        return true
    }
}
