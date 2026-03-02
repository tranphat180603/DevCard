let mintCardsQuery = """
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