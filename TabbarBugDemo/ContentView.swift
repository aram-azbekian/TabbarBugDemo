//
//  ContentView.swift
//  TabbarBugDemo
//
//  Created by aram.azbekyan on 11.02.2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
		TabView {
			FirstTabView()
				.tabItem {
					Text("First")
				}

			Text("Second Tab")
				.tabItem {
					Text("Second")
				}
		}
		.onAppear {
			UITabBar.appearance().backgroundColor = .lightGray
			UITabBar.appearance().unselectedItemTintColor = .black
		}
    }
}

#Preview {
    ContentView()
}
