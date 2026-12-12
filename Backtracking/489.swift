class Solution {
    func cleanRoom(_ robot: Robot) {
        var visited = Set<[Int]>()
        let dirs = [[-1, 0], [0, 1], [1, 0], [0, -1]]

        func goBack() {
            robot.turnRight()
            robot.turnRight()
            robot.move()
            robot.turnRight()
            robot.turnRight()
        }

        func dfs(_ x: Int, _ y: Int, _ d: Int) {
            visited.insert([x, y])
            robot.clean()
            for i in 0..<4 {
                let nd = (d + i) % 4
                let nx = x + dirs[nd][0]
                let ny = y + dirs[nd][1]
                if !visited.contains([nx, ny]) && robot.move() {
                    dfs(nx, ny, nd)
                    goBack()
                }
                robot.turnRight()
            }
        }

        dfs(0, 0, 0)
    }
}
