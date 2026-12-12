class Solution {
    func countShips(_ sea: Sea, _ topRight: Point, _ bottomLeft: Point) -> Int {
        if topRight.x < bottomLeft.x || topRight.y < bottomLeft.y { return 0 }
        if !sea.hasShips(topRight, bottomLeft) { return 0 }
        if topRight.x == bottomLeft.x && topRight.y == bottomLeft.y { return 1 }
        let midX = (topRight.x + bottomLeft.x) / 2
        let midY = (topRight.y + bottomLeft.y) / 2
        return countShips(sea, Point(midX, midY), bottomLeft)
            + countShips(sea, topRight, Point(midX + 1, midY + 1))
            + countShips(sea, Point(midX, topRight.y), Point(bottomLeft.x, midY + 1))
            + countShips(sea, Point(topRight.x, midY), Point(midX + 1, bottomLeft.y))
    }
}
