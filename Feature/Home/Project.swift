import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.module(
    name: "Home",
    roles: [.interface, .sources, .tests],
    interfaceDependencies: [
        .project(target: "DomainInterface", path: "../../Domain")
    ],
    sourcesDependencies: [
        .project(target: "DomainInterface", path: "../../Domain"),
        .project(target: "DesignSystemInterface", path: "../../Shared/DesignSystem"),
        .project(target: "DesignSystem", path: "../../Shared/DesignSystem")
    ],
    testsDependencies: [
        .project(target: "DomainInterface", path: "../../Domain"),
        .project(target: "DomainTesting", path: "../../Domain")
    ]
)
