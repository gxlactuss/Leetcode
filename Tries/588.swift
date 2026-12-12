class FileSystem {
    private class Entry {
        var children: [String: Entry] = [:]
        var content: String? = nil
    }

    private let root = Entry()

    init() {}

    private func parts(_ path: String) -> [String] {
        return path.split(separator: "/").map { String($0) }
    }

    func ls(_ path: String) -> [String] {
        var cur = root
        for p in parts(path) {
            cur = cur.children[p]!
        }
        if cur.content != nil {
            return [parts(path).last!]
        }
        return cur.children.keys.sorted()
    }

    func mkdir(_ path: String) {
        var cur = root
        for p in parts(path) {
            if cur.children[p] == nil {
                cur.children[p] = Entry()
            }
            cur = cur.children[p]!
        }
    }

    func addContentToFile(_ filePath: String, _ content: String) {
        var cur = root
        for p in parts(filePath) {
            if cur.children[p] == nil {
                cur.children[p] = Entry()
            }
            cur = cur.children[p]!
        }
        cur.content = (cur.content ?? "") + content
    }

    func readContentFromFile(_ filePath: String) -> String {
        var cur = root
        for p in parts(filePath) {
            cur = cur.children[p]!
        }
        return cur.content ?? ""
    }
}
