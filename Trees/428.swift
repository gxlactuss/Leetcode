class Codec {
    func serialize(_ root: Node?) -> String {
        var out = [String]()
        func dfs(_ node: Node) {
            out.append(String(node.val))
            out.append(String(node.children.count))
            for child in node.children {
                dfs(child)
            }
        }
        if let root = root { dfs(root) }
        return out.joined(separator: ",")
    }

    func deserialize(_ data: String) -> Node? {
        if data.isEmpty { return nil }
        let tokens = data.split(separator: ",").map { Int($0)! }
        var index = 0
        func build() -> Node {
            let node = Node(tokens[index])
            let count = tokens[index + 1]
            index += 2
            for _ in 0..<count {
                node.children.append(build())
            }
            return node
        }
        return build()
    }
}
