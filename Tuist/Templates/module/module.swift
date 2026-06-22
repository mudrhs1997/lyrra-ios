import ProjectDescription

private let nameAttribute: Template.Attribute = .required("name")

let template = Template(
    description: "A new lyrra module (Interface + Sources + Tests) using the shared Module helper.",
    attributes: [
        nameAttribute
    ],
    items: [
        .string(
            path: "{{ name }}/Project.swift",
            contents: """
            import ProjectDescription
            import ProjectDescriptionHelpers

            let project = Project.module(
                name: "{{ name }}",
                roles: [.interface, .sources, .tests],
                testsDependencies: [
                    .target(name: "{{ name }}Interface"),
                ]
            )
            """
        ),
        .string(
            path: "{{ name }}/Interface/{{ name }}Interface.swift",
            contents: """
            /// Public contract for the {{ name }} module. Other modules depend
            /// only on this interface, never on the implementation.
            public protocol {{ name }}Service {
                func run()
            }
            """
        ),
        .string(
            path: "{{ name }}/Sources/Default{{ name }}Service.swift",
            contents: """
            import {{ name }}Interface

            /// Default implementation of `{{ name }}Service`.
            public struct Default{{ name }}Service: {{ name }}Service {
                public init() {}

                public func run() {}
            }
            """
        ),
        .string(
            path: "{{ name }}/Tests/{{ name }}Tests.swift",
            contents: """
            import XCTest
            @testable import {{ name }}

            final class {{ name }}Tests: XCTestCase {
                func test_service_runs() {
                    Default{{ name }}Service().run()
                }
            }
            """
        )
    ]
)
