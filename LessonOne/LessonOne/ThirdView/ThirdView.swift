

import SwiftUI
struct ThirdView: View {
    @State var openSheet: Bool = false
    var body: some View {
        Button("open Modal") {
            openSheet.toggle()
        }
        .sheet(isPresented: $openSheet) {
            ModalView()
        }
    }
}

struct ModalView: View {
    @Environment(\.dismiss) var dismiss
    @State private var someText: String = ""
    var body: some View {
        VStack {
            HStack {
               
                Text("Close here")
                Image(systemName: "chevron.right.2")
                Spacer()
                Button("", systemImage: "xmark") {
                    dismiss()
                }
            }
            .padding(.horizontal)
            .padding(.vertical)
            Text("Hello, World")
                .padding()
            Text("It's a modal view")
                .padding()
            UiKitTextField(text: $someText, placeHolder: "EnterSmt")
        }
        .padding(.horizontal)
       
    }
}
