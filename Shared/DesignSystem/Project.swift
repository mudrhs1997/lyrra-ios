import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.module(
    name: "DesignSystem",
    roles: [.interface, .sources, .tests],
    testsDependencies: [
        .target(name: "DesignSystemInterface")
    ]
)
