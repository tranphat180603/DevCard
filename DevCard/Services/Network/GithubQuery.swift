enum GithubQuery {
static let discoverUsersQuery = """
    query DiscoverUsers($after: String) {
    search(
        type: USER
        query: "followers: > 500"
        first: 50
        after: $after
    ) {
        pageInfo {
        hasNextPage
        endCursor
        }
        nodes {
        ... on User {
            login
            name
            avatarUrl
            }
        }
      }
    }
"""

static let mintCardsQuery = """
query MintCards($login: String!, $after: String) {
  user(login: $login) {

    followers {
      totalCount
    }

    organizations(first: 10) {
      nodes {
        login
        name
        avatarUrl
      }
    }

    repositories(
      first: 10
      after: $after
      ownerAffiliations: OWNER
      isFork: false
    ) {
      pageInfo {
        hasNextPage
        endCursor
      }
      nodes {
        stargazerCount
        languages(first: 5, orderBy: {field: SIZE, direction: DESC}) {
          edges {
            size
            node {
              name
            }
          }
        }
      }
    }
  }
}
"""
}