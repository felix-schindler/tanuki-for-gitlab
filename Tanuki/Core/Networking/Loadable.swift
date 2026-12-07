//
//  Loadable.swift
//  Tanuki
//

import Foundation

enum LoadableError: LocalizedError {
	case empty
	case notFound(String)

	var errorDescription: String? {
		switch self {
		case .empty: "The server returned no data."
		case .notFound(let detail): detail
		}
	}
}

/// One state for every screen that loads data.
struct Loadable<Value> {
	var value: Value?
	var error: Error?
	var isLoading = false
	var isLoadingMore = false

	var isInitialLoading: Bool { value == nil && isLoading }
	var isColdFailure: Bool { value == nil && error != nil }
}
