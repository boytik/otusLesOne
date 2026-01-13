//
//  ContentView.swift
//  LessonOne
//
//  Created by Евгений on 06.01.2026.
//

import SwiftUI

enum ScreensView {
    case first, second, third
}

struct ContentView: View {
    @State var selectedItem: Int? = nil
    
    @State private var currentScreen: ScreensView = .first
    var body: some View {
        TabView(selection: $currentScreen) {
            FirstScreenView(changeScreen: $currentScreen, selectedItem: $selectedItem)
                .tag(ScreensView.first)
                .tabItem { Label("First", systemImage:"arrowshape.up.circle")}
            SecondScreenView(selectedIndex: $selectedItem)
                .tag(ScreensView.second)
                .tabItem {
                    Label ("Second", systemImage: "menucard.fill")
                }
            ThirdView()
                .tag(ScreensView.third)
                .tabItem {
                    Label ("Third", systemImage: "person.crop.circle.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
