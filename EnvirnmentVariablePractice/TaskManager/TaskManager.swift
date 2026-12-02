//
//  TaskManager.swift
//  EnvirnmentVariablePractice
//
//  Created by Tahir Awan on 02/12/2026.
//

import Foundation
import Combine




class TaskManager: ObservableObject{
    
    @Published var tasks: [String] = ["Buy groceries", "Study SwiftUI"]
    
    
}
