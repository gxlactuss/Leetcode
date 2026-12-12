class Solution {
    func shortestDistance(_ maze: [[Int]], _ start: [Int], _ destination: [Int]) -> Int {
        let m = maze.count
        let n = maze[0].count
        let dirs = [(0, 1), (1, 0), (0, -1), (-1, 0)]
        var dist = [[Int]](repeating: [Int](repeating: Int.max, count: n), count: m)
        dist[start[0]][start[1]] = 0
        var heap = Heap<(d: Int, r: Int, c: Int)> { $0.d < $1.d }
        heap.push((0, start[0], start[1]))
        while let (d, r, c) = heap.pop() {
            if d > dist[r][c] { continue }
            if r == destination[0] && c == destination[1] { return d }
            for (dr, dc) in dirs {
                var nr = r
                var nc = c
                var steps = 0
                while nr + dr >= 0 && nr + dr < m && nc + dc >= 0 && nc + dc < n && maze[nr + dr][nc + dc] == 0 {
                    nr += dr
                    nc += dc
                    steps += 1
                }
                if d + steps < dist[nr][nc] {
                    dist[nr][nc] = d + steps
                    heap.push((d + steps, nr, nc))
                }
            }
        }
        return -1
    }
}

struct Heap<T> {
    private var items = [T]()
    private let areSorted: (T, T) -> Bool

    init(_ areSorted: @escaping (T, T) -> Bool) {
        self.areSorted = areSorted
    }

    var count: Int { items.count }
    var isEmpty: Bool { items.isEmpty }
    var top: T? { items.first }

    mutating func push(_ item: T) {
        items.append(item)
        var i = items.count - 1
        while i > 0 {
            let parent = (i - 1) / 2
            if !areSorted(items[i], items[parent]) { break }
            items.swapAt(i, parent)
            i = parent
        }
    }

    @discardableResult
    mutating func pop() -> T? {
        guard !items.isEmpty else { return nil }
        items.swapAt(0, items.count - 1)
        let item = items.removeLast()
        var i = 0
        while true {
            let left = 2 * i + 1
            let right = left + 1
            var best = i
            if left < items.count && areSorted(items[left], items[best]) { best = left }
            if right < items.count && areSorted(items[right], items[best]) { best = right }
            if best == i { break }
            items.swapAt(i, best)
            i = best
        }
        return item
    }
}
