class Solution {
    func applySubstitutions(_ replacements: [[String]], _ text: String) -> String {
        var raw = [Character: String]()
        for pair in replacements {
            raw[Character(pair[0])] = pair[1]
        }
        var memo = [Character: String]()

        func expand(_ source: String) -> String {
            var result = ""
            let chars = Array(source)
            var i = 0
            while i < chars.count {
                if chars[i] == "%" {
                    result += resolve(chars[i + 1])
                    i += 3
                } else {
                    result.append(chars[i])
                    i += 1
                }
            }
            return result
        }

        func resolve(_ key: Character) -> String {
            if let cached = memo[key] {
                return cached
            }
            let value = expand(raw[key]!)
            memo[key] = value
            return value
        }

        return expand(text)
    }
}
