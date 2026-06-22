import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.module(
    name: "Domain",
    roles: [.interface, .sources, .testing, .tests],
    testsDependencies: [
        .target(name: "DomainInterface"),
        .target(name: "DomainTesting")
    ]
)
