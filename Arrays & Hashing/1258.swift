class Solution {
    func generateSentences(_ synonyms: [[String]], _ text: String) -> [String] {
        var parent = [String: String]()
        func find(_ x: String) -> String {
            var root = x
            while parent[root] != root { root = parent[root]! }
            var cur = x
            while parent[cur] != root {
                let next = parent[cur]!
                parent[cur] = root
                cur = next
            }
            return root
        }
        for pair in synonyms {
            for w in pair where parent[w] == nil { parent[w] = w }
            parent[find(pair[0])] = find(pair[1])
        }
        var groups = [String: [String]]()
        for w in parent.keys { groups[find(w), default: []].append(w) }
        for key in groups.keys { groups[key]!.sort() }
        var results = [[String]]([[]])
        for word in text.split(separator: " ").map(String.init) {
            let options = parent[word] != nil ? groups[find(word)]! : [word]
            var next = [[String]]()
            for prefix in results {
                for option in options { next.append(prefix + [option]) }
            }
            results = next
        }
        return results.map { $0.joined(separator: " ") }.sorted()
    }
}
