import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.module(
    name: "Data",
    roles: [.sources, .tests],
    sourcesDependencies: [
        .project(target: "DomainInterface", path: "../Domain")
    ],
    testsDependencies: [
        .project(target: "DomainInterface", path: "../Domain")
    ]
)
