class SnakeGame {
    private let width: Int
    private let height: Int
    private let food: [[Int]]
    private var foodIndex = 0
    private var body = [Int]()
    private var head = 0
    private var occupied = Set<Int>()
    private var row = 0
    private var col = 0

    init(_ width: Int, _ height: Int, _ food: [[Int]]) {
        self.width = width
        self.height = height
        self.food = food
        body.append(0)
        occupied.insert(0)
    }

    func move(_ direction: String) -> Int {
        switch direction {
        case "U": row -= 1
        case "D": row += 1
        case "L": col -= 1
        default: col += 1
        }
        if row < 0 || row >= height || col < 0 || col >= width { return -1 }
        let tailKey = body[head]
        let key = row * width + col
        if foodIndex < food.count && food[foodIndex][0] == row && food[foodIndex][1] == col {
            foodIndex += 1
        } else {
            occupied.remove(tailKey)
            head += 1
        }
        if occupied.contains(key) { return -1 }
        occupied.insert(key)
        body.append(key)
        return foodIndex
    }
}
