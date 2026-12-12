class Solution {
    func countSeniors(_ details: [String]) -> Int {
        details.filter {
            let a = Array($0.utf8)
            return (Int(a[11] - 48) * 10 + Int(a[12] - 48)) > 60
        }.count
    }
}
