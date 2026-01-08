//
//  FirstScreenView.swift
//  LessonOne
//
//  Created by Евгений on 06.01.2026.
//

import SwiftUI
struct FirstScreenView: View {
    @Binding var changeScreen: ScreensView
    @Binding var selectedItem: Int?
    @State var items: Int = 0
    var body: some View {
        VStack {
            Text("It's First Screen")
            Button("Jump to SecondScreen") {
                selectedItem = nil
                selectedItem = items
                changeScreen = .second
            }
            Picker("Selected item", selection: $items) {
                ForEach(0..<7) { index in
                    Text("Row \(index)")
                        .tag(index)
                }
            }
        }
        .onAppear() {
            items = selectedItem ?? 0
        }
     
        
    }
}
