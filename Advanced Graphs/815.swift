class Solution {
    func numBusesToDestination(_ routes: [[Int]], _ source: Int, _ target: Int) -> Int {
        if source == target { return 0 }
        var stopToRoutes = [Int: [Int]]()
        for (i, route) in routes.enumerated() {
            for stop in route {
                stopToRoutes[stop, default: []].append(i)
            }
        }
        var visitedRoutes = Set<Int>()
        var visitedStops: Set<Int> = [source]
        var queue = [source]
        var buses = 0
        while !queue.isEmpty {
            buses += 1
            var next = [Int]()
            for stop in queue {
                for r in stopToRoutes[stop] ?? [] where visitedRoutes.insert(r).inserted {
                    for s in routes[r] {
                        if s == target { return buses }
                        if visitedStops.insert(s).inserted { next.append(s) }
                    }
                }
            }
            queue = next
        }
        return -1
    }
}
