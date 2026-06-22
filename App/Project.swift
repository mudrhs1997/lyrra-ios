import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "App",
    organizationName: "lyrra",
    targets: [
        .target(
            name: "lyrra",
            destinations: ModuleConstants.destinations,
            product: .app,
            bundleId: "\(ModuleConstants.bundlePrefix).App",
            deploymentTargets: ModuleConstants.deploymentTargets,
            infoPlist: .extendingDefault(with: [
                "CFBundleDisplayName": "lyrra",
                "UILaunchScreen": ["UIColorName": ""]
            ]),
            sources: ["Sources/**"],
            dependencies: [
                .project(target: "HomeInterface", path: "../Feature/Home"),
                .project(target: "Home", path: "../Feature/Home"),
                .project(target: "DomainInterface", path: "../Domain"),
                .project(target: "Domain", path: "../Domain"),
                .project(target: "Data", path: "../Data"),
                .project(target: "DesignSystemInterface", path: "../Shared/DesignSystem"),
                .project(target: "DesignSystem", path: "../Shared/DesignSystem")
            ]
        )
    ]
)
