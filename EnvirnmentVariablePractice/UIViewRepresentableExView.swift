//
//  UIViewRepresentableExView.swift
//  EnvirnmentVariablePractice
//
//  Created by Tahir Awan on 02/12/2026.
//

import SwiftUI
import UIKit

class UIKitMessageViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .secondarySystemBackground
        view.layer.cornerRadius = 12
        
        let label = UILabel()
        label.text = "Hello, from UIKit!"
        label.font = .preferredFont(forTextStyle: .title2)
        label.textColor = .label
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}

// 2. UIViewControllerRepresentable wrapper for SwiftUI
struct UIKitMessageWrapper: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIKitMessageViewController {
        UIKitMessageViewController()
    }
    
    func updateUIViewController(_ uiViewController: UIKitMessageViewController, context: Context) {
        // No dynamic state updates needed for static text
    }
}

struct UIViewRepresentableExView: View {
    
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Hello, from SwiftUI!")
                .font(.title2.bold())
                .foregroundStyle(.indigo)
            
            UIKitMessageWrapper()
                .frame(height: 120)
        }
        .padding()
    }
}

#Preview {
    UIViewRepresentableExView()
}
