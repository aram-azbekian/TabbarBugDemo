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
	@State private var path: [String] = []
	var body: some View {
		NavigationStack(path: $path) {
			VStack {
				Text("First tab")
				Button("Go to Second Screen") {
					path.append("abob")
				}
			}
			.navigationDestination(for: String.self) { _ in
				AnotherScreen()
			}
		}
		.environmentObject(viewModel)
		.toolbar(viewModel.isTabbarVisible ? .visible : .hidden, for: .tabBar)
	}
}

struct AnotherScreen: View {
	@EnvironmentObject var viewModel: FistTabViewModel
	var body: some View {
		Text("Another Screen")
			.onAppear {
				viewModel.isTabbarVisible = false
			}
			.onDisappear {
				viewModel.isTabbarVisible = true
			}
	}
}

class FistTabViewModel: ObservableObject {
	@Published var isTabbarVisible: Bool = true
}
