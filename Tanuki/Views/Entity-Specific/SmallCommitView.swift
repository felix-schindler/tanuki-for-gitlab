//
//  SmallCommitView.swift
//  Tanuki
//
//  Created by Felix Schindler on 29.03.24.
//

import SwiftUI
import TanukiShared

struct SmallCommitView: View {
	private let projectId: Int?
	private let fullPath: String?
	private let commit: NewCommit

	@State
	private var showVerified = false

	init(_ commit: NewCommit, _ projectId: Int? = nil, fullPath: String? = nil) {
		self.commit = commit
		self.projectId = projectId
		self.fullPath = fullPath
	}

	private var isVerified: Bool {
		commit._signatureVerificationStatus?.starts(with: "VERIFIED") ?? false
	}

	public var body: some View {
		HStack {
			if let id = self.projectId,
				let sha = commit.id.toStringId()
			{
				NavigationLink(
					destination: DiffLoader(projectId: id, commitSha: sha),
					label: {
						main
					}
				)
			} else {
				main
			}

			// Outside the link: a link nested in another link's label is not tappable.
			if commit._lastPipelineStatus != nil || isVerified {
				HStack {
					if let status = commit._lastPipelineStatus {
						PipelineStatus(status, fullPath: fullPath, iid: commit._lastPipelineIid)
					}

					if isVerified {
						RoundIconButton(
							"Verified", icon: "checkmark.seal"
						) {
							Haptics.shared.play(.light)
							showVerified = true
						}
						.tint(.green)
						.controlSize(.mini)
					}
				}
			}
		}
		.swipeActions {
			if let url = URL(string: commit.webUrl) {
				ShareButton(url)
			}
		}
	}

	private var main: some View {
		VStack(alignment: .leading) {
			HStack {
				if let title = commit.title, title.isNotEmpty {
					InlineMarkdown(title)
					Spacer()
				}
			}

			ScrollView(.horizontal) {
				HStack {
					if let author = commit._author {
						AuthorView(author)
					} else if let authorName = commit.authorName {
						PillView(authorName, icon: Icons.users.rawValue)
					}
					if let authoredDate = commit.authoredDate {
						PillView(Date.fromToString(authoredDate), icon: Icons.clock.rawValue)
					}
					PillView(commit.shortId)
						.textSelection(.enabled)
						.font(.system(.footnote, design: .monospaced))
				}
			}
			.font(.footnote)
		}.frame(maxWidth: .infinity, alignment: .leading)
			.sheet(isPresented: $showVerified) {
				VStack(alignment: .leading) {
					PopupHeader(
						title: "Verified commit",
						onClose: {
							showVerified = false
						})
					Text(
						"This commit was signed with a verified signature and the committer email was verified to belong to the same user."
					)
					Spacer()
				}
				.padding()
				.presentationDetents([.fraction(0.2), .medium])
			}
	}
}
