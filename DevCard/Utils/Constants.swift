enum GithubAPI {
    private static let apiKey = "" //github API key
    static let baseUrl = "https://api.github.com/graphql" //github API base URL
    static let headers = [
        "Authorization": "Bearer \(GithubAPI.apiKey)",
        "Content-Type": "application/json"
    ]
}

