func makeGraphQLRequest(query: GithubQuery, variables: [String: Any]) -> URLRequest {
    let url = URL(string: GithubAPI.baseUrl)!
    let body = [
        "query": query,
        "variables": variables
    ]
    let request = URLRequest(url: url)
    return request
}