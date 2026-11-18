// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI
@_spi(Execution) @_spi(Unsafe) import ApolloAPI

nonisolated public struct MergeRequestCommitsQuery: GraphQLQuery {
  public static let operationName: String = "MergeRequestCommits"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query MergeRequestCommits($first: Int!, $after: String, $fullPath: ID!, $iid: String!) { project(fullPath: $fullPath) { __typename id mergeRequest(iid: $iid) { __typename commits(first: $first, after: $after) { __typename pageInfo { __typename hasNextPage endCursor } nodes { __typename id title shortId authorName author { __typename avatarUrl name username } authoredDate webUrl signature { __typename verificationStatus } pipelines { __typename nodes { __typename iid status } } } } } } }"#
    ))

  public var first: Int32
  public var after: GraphQLNullable<String>
  public var fullPath: ID
  public var iid: String

  public init(
    first: Int32,
    after: GraphQLNullable<String>,
    fullPath: ID,
    iid: String
  ) {
    self.first = first
    self.after = after
    self.fullPath = fullPath
    self.iid = iid
  }

  @_spi(Unsafe) public var __variables: Variables? { [
    "first": first,
    "after": after,
    "fullPath": fullPath,
    "iid": iid
  ] }

  nonisolated public struct Data: GitLabAPI.SelectionSet {
    @_spi(Unsafe) public let __data: DataDict
    @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

    @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { GitLabAPI.Objects.Query }
    @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
      .field("project", Project?.self, arguments: ["fullPath": .variable("fullPath")]),
    ] }
    @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
      MergeRequestCommitsQuery.Data.self
    ] }

    /// Find a project.
    public var project: Project? { __data["project"] }

    /// Project
    ///
    /// Parent Type: `Project`
    nonisolated public struct Project: GitLabAPI.SelectionSet {
      @_spi(Unsafe) public let __data: DataDict
      @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

      @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { GitLabAPI.Objects.Project }
      @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("id", GitLabAPI.ID.self),
        .field("mergeRequest", MergeRequest?.self, arguments: ["iid": .variable("iid")]),
      ] }
      @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
        MergeRequestCommitsQuery.Data.Project.self
      ] }

      /// ID of the project.
      public var id: GitLabAPI.ID { __data["id"] }
      /// A single merge request of the project.
      public var mergeRequest: MergeRequest? { __data["mergeRequest"] }

      /// Project.MergeRequest
      ///
      /// Parent Type: `MergeRequest`
      nonisolated public struct MergeRequest: GitLabAPI.SelectionSet {
        @_spi(Unsafe) public let __data: DataDict
        @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

        @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { GitLabAPI.Objects.MergeRequest }
        @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("commits", Commits?.self, arguments: [
            "first": .variable("first"),
            "after": .variable("after")
          ]),
        ] }
        @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
          MergeRequestCommitsQuery.Data.Project.MergeRequest.self
        ] }

        /// Merge request commits.
        public var commits: Commits? { __data["commits"] }

        /// Project.MergeRequest.Commits
        ///
        /// Parent Type: `CommitConnection`
        nonisolated public struct Commits: GitLabAPI.SelectionSet {
          @_spi(Unsafe) public let __data: DataDict
          @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

          @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { GitLabAPI.Objects.CommitConnection }
          @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("pageInfo", PageInfo.self),
            .field("nodes", [Node?]?.self),
          ] }
          @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
            MergeRequestCommitsQuery.Data.Project.MergeRequest.Commits.self
          ] }

          /// Information to aid in pagination.
          public var pageInfo: PageInfo { __data["pageInfo"] }
          /// A list of nodes.
          public var nodes: [Node?]? { __data["nodes"] }

          /// Project.MergeRequest.Commits.PageInfo
          ///
          /// Parent Type: `PageInfo`
          nonisolated public struct PageInfo: GitLabAPI.SelectionSet {
            @_spi(Unsafe) public let __data: DataDict
            @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

            @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { GitLabAPI.Objects.PageInfo }
            @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("hasNextPage", Bool.self),
              .field("endCursor", String?.self),
            ] }
            @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
              MergeRequestCommitsQuery.Data.Project.MergeRequest.Commits.PageInfo.self
            ] }

            /// When paginating forwards, are there more items?
            public var hasNextPage: Bool { __data["hasNextPage"] }
            /// When paginating forwards, the cursor to continue.
            public var endCursor: String? { __data["endCursor"] }
          }

          /// Project.MergeRequest.Commits.Node
          ///
          /// Parent Type: `Commit`
          nonisolated public struct Node: GitLabAPI.SelectionSet {
            @_spi(Unsafe) public let __data: DataDict
            @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

            @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { GitLabAPI.Objects.Commit }
            @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("id", GitLabAPI.ID.self),
              .field("title", String?.self),
              .field("shortId", String.self),
              .field("authorName", String?.self),
              .field("author", Author?.self),
              .field("authoredDate", GitLabAPI.Time?.self),
              .field("webUrl", String.self),
              .field("signature", Signature?.self),
              .field("pipelines", Pipelines?.self),
            ] }
            @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
              MergeRequestCommitsQuery.Data.Project.MergeRequest.Commits.Node.self
            ] }

            /// ID (global ID) of the commit.
            public var id: GitLabAPI.ID { __data["id"] }
            /// Title of the commit message.
            public var title: String? { __data["title"] }
            /// Short SHA1 ID of the commit.
            public var shortId: String { __data["shortId"] }
            /// Commit authors name.
            public var authorName: String? { __data["authorName"] }
            /// Author of the commit.
            public var author: Author? { __data["author"] }
            /// Timestamp of when the commit was authored.
            public var authoredDate: GitLabAPI.Time? { __data["authoredDate"] }
            /// Web URL of the commit.
            public var webUrl: String { __data["webUrl"] }
            /// Signature of the commit.
            public var signature: Signature? { __data["signature"] }
            /// Pipelines of the commit ordered latest first.
            public var pipelines: Pipelines? { __data["pipelines"] }

            /// Project.MergeRequest.Commits.Node.Author
            ///
            /// Parent Type: `UserCore`
            nonisolated public struct Author: GitLabAPI.SelectionSet {
              @_spi(Unsafe) public let __data: DataDict
              @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

              @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { GitLabAPI.Objects.UserCore }
              @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
                .field("__typename", String.self),
                .field("avatarUrl", String?.self),
                .field("name", String.self),
                .field("username", String.self),
              ] }
              @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
                MergeRequestCommitsQuery.Data.Project.MergeRequest.Commits.Node.Author.self
              ] }

              /// URL of the user's avatar.
              public var avatarUrl: String? { __data["avatarUrl"] }
              /// Human-readable name of the user. Returns `****` if the user is a project bot and the requester does not have permission to view the project.
              public var name: String { __data["name"] }
              /// Username of the user. Unique within the instance of GitLab.
              public var username: String { __data["username"] }
            }

            /// Project.MergeRequest.Commits.Node.Signature
            ///
            /// Parent Type: `CommitSignature`
            nonisolated public struct Signature: GitLabAPI.SelectionSet {
              @_spi(Unsafe) public let __data: DataDict
              @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

              @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { GitLabAPI.Interfaces.CommitSignature }
              @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
                .field("__typename", String.self),
                .field("verificationStatus", GraphQLEnum<GitLabAPI.VerificationStatus>?.self),
              ] }
              @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
                MergeRequestCommitsQuery.Data.Project.MergeRequest.Commits.Node.Signature.self
              ] }

              /// Indicates verification status of the associated key or certificate.
              public var verificationStatus: GraphQLEnum<GitLabAPI.VerificationStatus>? { __data["verificationStatus"] }
            }

            /// Project.MergeRequest.Commits.Node.Pipelines
            ///
            /// Parent Type: `PipelineConnection`
            nonisolated public struct Pipelines: GitLabAPI.SelectionSet {
              @_spi(Unsafe) public let __data: DataDict
              @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

              @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { GitLabAPI.Objects.PipelineConnection }
              @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
                .field("__typename", String.self),
                .field("nodes", [Node?]?.self),
              ] }
              @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
                MergeRequestCommitsQuery.Data.Project.MergeRequest.Commits.Node.Pipelines.self
              ] }

              /// A list of nodes.
              public var nodes: [Node?]? { __data["nodes"] }

              /// Project.MergeRequest.Commits.Node.Pipelines.Node
              ///
              /// Parent Type: `Pipeline`
              nonisolated public struct Node: GitLabAPI.SelectionSet {
                @_spi(Unsafe) public let __data: DataDict
                @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

                @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { GitLabAPI.Objects.Pipeline }
                @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
                  .field("__typename", String.self),
                  .field("iid", String.self),
                  .field("status", GraphQLEnum<GitLabAPI.PipelineStatusEnum>.self),
                ] }
                @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
                  MergeRequestCommitsQuery.Data.Project.MergeRequest.Commits.Node.Pipelines.Node.self
                ] }

                /// Internal ID of the pipeline.
                public var iid: String { __data["iid"] }
                /// Status of the pipeline (CREATED, WAITING_FOR_RESOURCE, PREPARING, WAITING_FOR_CALLBACK, PENDING, RUNNING, FAILED, SUCCESS, CANCELED, CANCELING, SKIPPED, MANUAL, SCHEDULED)
                public var status: GraphQLEnum<GitLabAPI.PipelineStatusEnum> { __data["status"] }
              }
            }
          }
        }
      }
    }
  }
}
