class Solution {
    func minimumSemesters(_ n: Int, _ relations: [[Int]]) -> Int {
        var graph = [[Int]](repeating: [], count: n + 1)
        var indegree = [Int](repeating: 0, count: n + 1)
        for relation in relations {
            graph[relation[0]].append(relation[1])
            indegree[relation[1]] += 1
        }
        var current = (1...n).filter { indegree[$0] == 0 }
        var semesters = 0
        var taken = 0
        while !current.isEmpty {
            semesters += 1
            taken += current.count
            var next = [Int]()
            for course in current {
                for dependent in graph[course] {
                    indegree[dependent] -= 1
                    if indegree[dependent] == 0 {
                        next.append(dependent)
                    }
                }
            }
            current = next
        }
        return taken == n ? semesters : -1
    }
}
