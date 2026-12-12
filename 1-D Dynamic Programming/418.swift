class Solution {
    func wordsTyping(_ sentence: [String], _ rows: Int, _ cols: Int) -> Int {
        let text = Array(sentence.joined(separator: " ") + " ")
        let length = text.count
        var position = 0
        for _ in 0..<rows {
            position += cols
            if text[position % length] == " " {
                position += 1
            } else {
                while position > 0 && text[(position - 1) % length] != " " {
                    position -= 1
                }
            }
        }
        return position / length
    }
}
