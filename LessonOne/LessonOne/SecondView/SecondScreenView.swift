//
//  SecondScreenView.swift
//  LessonOne
//
//  Created by Евгений on 06.01.2026.
//

import SwiftUI
struct SecondScreenView: View {
    @Binding var selectedIndex: Int?
    let matrix: [String] = ["Вышел", "Зайчик", "Погулять", "Погулял", "Погулял", "И", "Вернулся домой"]
    var body: some View {
        NavigationView {
            List(matrix.indices, id: \.self) {row in
                NavigationLink(
                    destination: DetailView(text: matrix[row]),
                    tag: row,
                    selection: $selectedIndex
                ) {
                    Text("\(matrix[row])")
                }
                    
                
            }
        }
    }
}
struct DetailView: View {
    var text: String
    var body: some View {
        Text("\(text)")
    }
}
