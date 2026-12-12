class Solution {
    func employeeFreeTime(_ schedule: [[Interval]]) -> [Interval] {
        var all = [Interval]()
        for employee in schedule { all.append(contentsOf: employee) }
        all.sort { $0.start < $1.start }
        var result = [Interval]()
        guard var end = all.first?.end else { return result }
        for interval in all.dropFirst() {
            if interval.start > end {
                result.append(Interval(end, interval.start))
            }
            end = max(end, interval.end)
        }
        return result
    }
}
