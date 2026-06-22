import ProjectDescription

/// The set of target roles a module can expose.
///
/// Modules are split so that the public contract (`interface`) is separated
/// from the private implementation (`sources`), with optional `testing` fakes,
/// `tests`, and a standalone `demo` app. Not every module needs every role —
/// roles are opt-in via ``Project/module(name:roles:_:_:_:_:_:)``.
public enum ModuleRole: String, CaseIterable, Sendable {
    /// Public contracts (protocols, entities, routes) other modules depend on.
    case interface = "Interface"
    /// Concrete implementation, kept private to the module.
    case sources = "Sources"
    /// Shared mocks/stubs that satisfy the interface for tests.
    case testing = "Testing"
    /// Unit tests for the implementation.
    case tests = "Tests"
    /// Standalone app to run the module in isolation.
    case demo = "Demo"
}

/// Shared constants applied to every generated module target.
public enum ModuleConstants {
    /// Reverse-DNS prefix for every bundle identifier in the workspace.
    public static let bundlePrefix = "io.lyrra"
    /// Platform destinations every module ships to.
    public static let destinations: Destinations = .iOS
    /// Minimum OS the workspace supports.
    public static let deploymentTargets: DeploymentTargets = .iOS("18.0")
}

public extension Project {
    /// Builds a `Project` for a single module, materialising the requested
    /// ``ModuleRole``s into Tuist targets with consistent `io.lyrra.*` bundle
    /// identifiers and wiring the conventional intra-module dependencies
    /// (Sources/Testing depend on Interface; Tests depend on Sources; Demo
    /// depends on Sources).
    ///
    /// - Parameters:
    ///   - name: Module name. The Sources target is named exactly `name`;
    ///     other targets are suffixed (`<name>Interface`, `<name>Tests`, …).
    ///   - roles: Which roles to generate. Cross-cutting dependencies for each
    ///     role are passed via the `*Dependencies` parameters.
    static func module(
        name: String,
        roles: Set<ModuleRole>,
        interfaceDependencies: [TargetDependency] = [],
        sourcesDependencies: [TargetDependency] = [],
        testingDependencies: [TargetDependency] = [],
        testsDependencies: [TargetDependency] = [],
        demoDependencies: [TargetDependency] = []
    ) -> Project {
        var targets: [Target] = []

        if roles.contains(.interface) {
            targets.append(.libraryModule(
                name: "\(name)Interface",
                bundleIdSuffix: "\(name).interface",
                folder: ModuleRole.interface.rawValue,
                dependencies: interfaceDependencies
            ))
        }

        if roles.contains(.sources) {
            var dependencies = sourcesDependencies
            if roles.contains(.interface) {
                dependencies.insert(.target(name: "\(name)Interface"), at: 0)
            }
            targets.append(.libraryModule(
                name: name,
                bundleIdSuffix: name,
                folder: ModuleRole.sources.rawValue,
                dependencies: dependencies
            ))
        }

        if roles.contains(.testing) {
            var dependencies = testingDependencies
            if roles.contains(.interface) {
                dependencies.insert(.target(name: "\(name)Interface"), at: 0)
            }
            targets.append(.libraryModule(
                name: "\(name)Testing",
                bundleIdSuffix: "\(name).testing",
                folder: ModuleRole.testing.rawValue,
                dependencies: dependencies
            ))
        }

        if roles.contains(.tests) {
            var dependencies = testsDependencies
            if roles.contains(.sources) {
                dependencies.insert(.target(name: name), at: 0)
            }
            targets.append(.testsModule(
                name: "\(name)Tests",
                bundleIdSuffix: "\(name).tests",
                dependencies: dependencies
            ))
        }

        if roles.contains(.demo) {
            var dependencies = demoDependencies
            if roles.contains(.sources) {
                dependencies.insert(.target(name: name), at: 0)
            }
            targets.append(.demoModule(
                name: "\(name)Demo",
                bundleIdSuffix: "\(name).demo",
                dependencies: dependencies
            ))
        }

        return Project(
            name: name,
            organizationName: "lyrra",
            targets: targets
        )
    }
}

private extension Target {
    static func libraryModule(
        name: String,
        bundleIdSuffix: String,
        folder: String,
        dependencies: [TargetDependency]
    ) -> Target {
        .target(
            name: name,
            destinations: ModuleConstants.destinations,
            product: .staticFramework,
            bundleId: "\(ModuleConstants.bundlePrefix).\(bundleIdSuffix)",
            deploymentTargets: ModuleConstants.deploymentTargets,
            infoPlist: .default,
            sources: ["\(folder)/**"],
            dependencies: dependencies
        )
    }

    static func testsModule(
        name: String,
        bundleIdSuffix: String,
        dependencies: [TargetDependency]
    ) -> Target {
        .target(
            name: name,
            destinations: ModuleConstants.destinations,
            product: .unitTests,
            bundleId: "\(ModuleConstants.bundlePrefix).\(bundleIdSuffix)",
            deploymentTargets: ModuleConstants.deploymentTargets,
            infoPlist: .default,
            sources: ["\(ModuleRole.tests.rawValue)/**"],
            dependencies: dependencies
        )
    }

    static func demoModule(
        name: String,
        bundleIdSuffix: String,
        dependencies: [TargetDependency]
    ) -> Target {
        .target(
            name: name,
            destinations: ModuleConstants.destinations,
            product: .app,
            bundleId: "\(ModuleConstants.bundlePrefix).\(bundleIdSuffix)",
            deploymentTargets: ModuleConstants.deploymentTargets,
            infoPlist: .extendingDefault(with: [
                "UILaunchScreen": ["UIColorName": ""]
            ]),
            sources: ["\(ModuleRole.demo.rawValue)/**"],
            dependencies: dependencies
        )
    }
}
