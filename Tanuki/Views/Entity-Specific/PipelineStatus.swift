//
//  PipelineStatus.swift
//  Tanuki
//
//  Created by Felix Schindler on 26.02.24.
//

import GitLabAPI
import SwiftUI

struct PipelineStatus: View {
	private let state: GraphQLEnum<GitLabAPI.PipelineStatusEnum>
	private let icon: String
	private let color: SwiftUI.Color
	private let pipeline: (fullPath: String, iid: String)?

	@State
	private var showPipeline = false

	init(_ state: GraphQLEnum<GitLabAPI.PipelineStatusEnum>, fullPath: String? = nil, iid: String? = nil) {
		self.state = state

		let style = Self.style(for: state)
		self.icon = style.icon
		self.color = style.color

		if let fullPath, let iid {
			self.pipeline = (fullPath, iid)
		} else {
			self.pipeline = nil
		}
	}

	/// REST APIs return lowercase statuses (`"running"`); GraphQL uses uppercase enum cases.
	init(_ status: String) {
		self.init(GraphQLEnum<GitLabAPI.PipelineStatusEnum>(rawValue: status.uppercased()))
	}

	/// Shared icon/color mapping so list rows and pills can reuse it without the button.
	static func style(for state: GraphQLEnum<GitLabAPI.PipelineStatusEnum>) -> (
		icon: String, color: SwiftUI.Color
	) {
		switch state {
		case .created:
			("plus.circle", .orange)
		case .waitingForResource, .waitingForCallback:
			("pause.circle", .orange)
		case .success:
			("checkmark.circle", .green)
		case .failed:
			("minus.circle", .red)
		case .canceled:
			("slash.circle", .gray)
		case .skipped:
			("chevron.right.circle", .gray)
		case .manual:
			("person.crop.circle", .primary)
		case .scheduled:
			("hourglass.circle", .primary)
		default:
			("arrow.2.circlepath.circle", .orange)
		}
	}

	/// `"WAITING_FOR_RESOURCE"` → `"Waiting For Resource"`.
	static func label(for rawValue: String) -> String {
		rawValue.split(separator: "_").joined(separator: " ").lowercased().capitalized
	}

	public var body: some View {
		if let pipeline {
			// A NavigationLink in a List row takes half the row's width and loses the button style,
			// so the round button pushes the destination itself.
			Button {
				showPipeline = true
			} label: {
				Image(systemName: icon)
					.foregroundStyle(self.color)
			}
			.labelStyle(.iconOnly)
			.controlSize(.mini)
			.adaptiveButtonStyle()
			.buttonBorderShape(.circle)
			.accessibilityLabel("Pipeline status")
			.navigationDestination(isPresented: $showPipeline) {
				PipelineLoader(fullPath: pipeline.fullPath, iid: pipeline.iid)
			}
		} else {
			Image(systemName: icon)
				.foregroundStyle(self.color)
				.frame(minWidth: 30, minHeight: 30)
				.accessibilityLabel("Pipeline status: \(state.rawValue)")
		}
	}
}

#Preview {
	VStack {
		ForEach(GraphQLEnum<GitLabAPI.PipelineStatusEnum>.allCases, id: \.self) { state in
			PipelineStatus(state)
		}
	}
}
