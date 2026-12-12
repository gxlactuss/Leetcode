class FileSystem {
    private var paths = [String: Int]()

    init() {}

    func createPath(_ path: String, _ value: Int) -> Bool {
        if path.isEmpty || path == "/" || paths[path] != nil { return false }
        let parent = String(path[..<path.lastIndex(of: "/")!])
        if !parent.isEmpty && paths[parent] == nil { return false }
        paths[path] = value
        return true
    }

    func get(_ path: String) -> Int {
        paths[path] ?? -1
    }
}
