

import SwiftUI
import UIKit

struct UiKitTextField: UIViewRepresentable {
    @Binding var text: String
    
    var placeHolder: String = ""
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default
    var returnKeyType: UIReturnKeyType = .done
    
    func makeCoordinator() -> Coordinator {
        Coordinator(text: $text)
    }
    
    func makeUIView(context: Context) -> UITextField {
        let tf = UITextField()
        tf.borderStyle = .roundedRect
        tf.isSecureTextEntry = isSecure
        tf.keyboardType = keyboardType
        tf.returnKeyType = returnKeyType
        
        tf.delegate = context.coordinator
        tf.addTarget( context.coordinator,
                      action: #selector(Coordinator.textDidChange(_:)),
                      for: .editingChanged)
        return tf
    }
    
    func updateUIView(_ uiView: UITextField, context: Context ) {
        if uiView.text != text {
            uiView.text = text
        }
        uiView.placeholder = placeHolder
        uiView.isSecureTextEntry = isSecure
        uiView.keyboardType = keyboardType
        uiView.returnKeyType = returnKeyType
    }
    
    final class Coordinator: NSObject, UITextFieldDelegate {
        
        private var text: Binding<String>
        
        init(text: Binding<String>) {
            self.text = text
        }
        
        @objc func textDidChange( _ sender: UITextField) {
            text.wrappedValue = sender.text ?? ""
        }
        
        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            textField.resignFirstResponder()
            return true
        }
    }
}
