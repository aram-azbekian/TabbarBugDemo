//
//  FirstTabView.swift
//  TabbarBugDemo
//
//  Created by aram.azbekyan on 11.02.2026.
//

import SwiftUI
import Combine

struct FirstTabView: View {
	@StateObject private var viewModel = FistTabViewModel()
	var body: some View {
		NavigationStack(path: Binding(get: { viewModel.state.path }, set: { viewModel.state.path = $0 })) {
			VStack {
				Text("First tab")
				Button("Go to Second Screen") {
					let state = UIState(isTabbarVisible: false, path: ["abob"])
					viewModel.state = state
				}
			}
			.navigationDestination(for: String.self) { _ in
				AnotherScreen()
			}
		}
		.environmentObject(viewModel)
		.toolbar(viewModel.state.isTabbarVisible ? .visible : .hidden, for: .tabBar)
	}
}

struct AnotherScreen: View {
	@EnvironmentObject var viewModel: FistTabViewModel
	var body: some View {
		VStack {
			Text("Another Screen")
			Button("Go Back") {
				let state = UIState(isTabbarVisible: true, path: [])
				viewModel.state = state
			}
		}
		.navigationBarBackButtonHidden()
	}
}

struct UIState {
	var isTabbarVisible: Bool
	var path: [String]
}

class FistTabViewModel: ObservableObject {
	@Published var state: UIState = .init(isTabbarVisible: true, path: [])
}
