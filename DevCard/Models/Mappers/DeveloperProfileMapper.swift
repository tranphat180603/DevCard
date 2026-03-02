func mapGithubUserToDeveloperProfile(user: GithubUser) -> DeveloperProfile {
    return DeveloperProfile(
        name: user.name,
        avatarUrl: user.avatarUrl,
        guild: user.guild,
        releaseYear: user.releaseYear,
        className: user.className,
        rarity: user.rarity
    )
}