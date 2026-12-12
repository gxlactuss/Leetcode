class Solution {
    func crawl(_ startUrl: String, _ htmlParser: HtmlParser) -> [String] {
        func host(_ url: String) -> Substring {
            let rest = url.dropFirst(7)
            return rest.prefix { $0 != "/" }
        }
        let target = host(startUrl)
        var visited: Set<String> = [startUrl]
        var queue = [startUrl]
        var head = 0
        while head < queue.count {
            let url = queue[head]
            head += 1
            for next in htmlParser.getUrls(url) where host(next) == target && !visited.contains(next) {
                visited.insert(next)
                queue.append(next)
            }
        }
        return queue
    }
}
