struct DeveloperProfile {
    let name: String
    let avatarUrl: String
    let guild: String
    let releaseYear: String
    let className: Class
    let rarity: Rarity
}

enum Class {
    case alchemist
    case architect
    case orchestrator
    case guardian
    case primordial
    case overclocker
    case chancellor
    case analyst
}

func mapLanguageToClass(_ lang: String) -> Class {
    switch lang {

    // Alchemist — data / science / scripting
    case "Python", "Jupyter Notebook", "R", "Julia", "MATLAB":
        return .alchemist

    // Architect — product / frontend / mobile
    case "JavaScript", "TypeScript", "HTML", "CSS",
         "Swift", "Dart", "Objective-C++",
         "Vue", "Svelte", "SCSS", "Kotlin Multiplatform":
        return .architect

    // Orchestrator — infra / automation
    case "Go", "Shell", "Dockerfile", "HCL",
         "Makefile", "PowerShell", "Nix":
        return .orchestrator

    // Guardian — correctness / safety
    case "Rust", "Zig", "Haskell", "Elm", "OCaml", "F#":
        return .guardian

    // Primordial — bare metal
    case "C", "Assembly", "Objective-C", "V":
        return .primordial

    // Overclocker — performance engines
    case "C++", "CUDA", "Fortran":
        return .overclocker

    // Chancellor — enterprise ecosystems
    case "Java", "C#", "Kotlin", "Scala", "Groovy", "Visual Basic .NET":
        return .chancellor

    // Analyst — data logic
    case "SQL", "PLpgSQL", "TSQL":
        return .analyst

    // Mobile-native builders
    case "Kotlin", "Dart":
        return .architect

    // Functional web / backend hybrids
    case "Elixir", "Erlang":
        return .orchestrator

    // Game / scripting layer
    case "Lua":
        return .architect

    // Systems + backend hybrid
    case "Swift", "Crystal":
        return .architect

    // JVM scripting
    case "Clojure":
        return .chancellor

    // Default
    default:
        return .architect
    }
}

enum Rarity {
    case common
    case uncommon
    case rare
    case epic
    case legendary
    case mythic
}

func rarity(from score: Int) -> Rarity {
    switch score {
    case 0..<50:
        return .common
    case 50..<200:
        return .uncommon
    case 200..<1000:
        return .rare
    case 1000..<5000:
        return .epic
    case 5000..<20000:
        return .legendary
    default:
        return .mythic
    }
}