//
//  AppStoreReview.swift
//  Tanuki
//
//  Created by Felix Schindler on 18.02.26.
//

import SwiftUI

struct AppStoreReview: View {
	public var body: some View {
		Link(destination: URL(string: "https://apps.apple.com/app/id6446419487?action=write-review")!) {
			Label("App Store Review", systemImage: Icons.star.rawValue)
		}
	}
}

#Preview {
	AppStoreReview()
}
