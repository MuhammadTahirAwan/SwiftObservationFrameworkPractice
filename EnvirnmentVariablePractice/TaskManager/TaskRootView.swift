//
//  TaskRootView.swift
//  EnvirnmentVariablePractice
//
//  Created by Tahir Awan on 02/12/2026.
//

import SwiftUI

struct TaskRootView: View {
    
    @State private var taskManager = TaskManager()
    
    var body: some View {
        VStack(spacing: 24) {
            TaskListView()
            Divider()
            
            AddTaskView()
            Divider()
            
            RemoveTaskView()
        }
        .padding()
        .environmentObject(taskManager)
    }
}



struct TaskListView: View {
    
    @EnvironmentObject var taskManager: TaskManager
    
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("All Tasks (\(taskManager.tasks.count))")
                .font(.headline)
            
            if taskManager.tasks.isEmpty {
                Text("No tasks available.")
                    .foregroundStyle(.secondary)
            } else {
                List {
                    ForEach(Array(taskManager.tasks.enumerated()), id: \.offset) { index, task in
                        Text("\(index+1): \(task)")
                    }
                }
                .listStyle(.plain)
            }
        }
    }
}


struct AddTaskView: View {
    
    
    @EnvironmentObject var taskManager: TaskManager
    @State private var newTaskTitle: String = ""
    
    var body: some View {
        VStack(spacing: 12) {
            Text("Add Task")
                .font(.headline)
            
            HStack {
                TextField("Enter task name", text: $newTaskTitle)
                    .textFieldStyle(.roundedBorder)
                
                Button("Add") {
                    let trimmed = newTaskTitle.trimmingCharacters(in: .whitespacesAndNewlines)
                    guard !trimmed.isEmpty else { return }
                    taskManager.tasks.append(trimmed)
                    newTaskTitle = ""
                }
                .buttonStyle(.borderedProminent)
                .disabled(newTaskTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
    }
}




struct RemoveTaskView: View {
    
    
    @EnvironmentObject var taskManager: TaskManager
    @State private var taskIndex: String = ""
    
    
    var body: some View {
        VStack(spacing: 12) {
            Text("Remove Task")
                .font(.headline)
            
            
            HStack {
                TextField("Enter task Index", text: $taskIndex)
                    .textFieldStyle(.roundedBorder)
                
                Button("Remove") {
                    
                    guard (Int(taskIndex) != nil) else { return }
                    taskManager.tasks.remove(at: Int(taskIndex)! - 1)
                    
                }
                .buttonStyle(.borderedProminent)
                
            }
        }
    }
}



#Preview {
    TaskRootView()
}
