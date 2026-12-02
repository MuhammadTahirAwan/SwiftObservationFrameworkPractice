import SwiftUI
import Observation
import Combine


class Counterclass: ObservableObject {
    @Published var counterValue: Int = 0
}

struct RootView: View {
    @State private var counterObj = Counterclass()
    var body: some View {
        
        
        VStack(spacing: 24) {
            CounterDisplayView()
            Divider()
            
            IncrementCounterView()
            Divider()
            
            DecrementCounterView()
        }
        .padding()
        .environmentObject(counterObj)
    }
}



struct CounterDisplayView: View {
    
    @EnvironmentObject var counterObj: Counterclass
    
    
    var body: some View {
        VStack(spacing: 12) {
            Text("View 1")
                .font(.headline)
            
            Text("Count: \(counterObj.counterValue)")
                .font(.largeTitle.bold())
            
           
        }
    }
}


struct IncrementCounterView: View {
    
    
    @EnvironmentObject var counterObj: Counterclass
    
    var body: some View {
        VStack(spacing: 12) {
            Text("View 2")
                .font(.headline)
            
            Text("Count: \(counterObj.counterValue)")
                .font(.largeTitle.bold())
            
            Button("Increment from View 2") {
                counterObj.counterValue += 1
            }
            .buttonStyle(.bordered)
        }
    }
}




struct DecrementCounterView: View {
    
    
    @EnvironmentObject var counterObj: Counterclass
    
    var body: some View {
        VStack(spacing: 12) {
            Text("View 3")
                .font(.headline)
            
            Text("Count: \(counterObj.counterValue)")
                .font(.largeTitle.bold())
            
            Button("Decrement from View 3") {
                counterObj.counterValue -= 1
            }
            .buttonStyle(.bordered)
        }
    }
}


#Preview {
    RootView()
}

/*
 
 Create a simple SwiftUI project where a shared counter value is displayed and updated across multiple views using `@EnvironmentObject`.
 
 What should be done
 *
 Steps to Implement
 Define a Counterclass:
 Conforms to ObservableObject and has a @Published property called counterValue.
 
 Create a Root View:
 Injects the Counterobject into the environment.
 Build Three Views:
 CounterDisplayView: Displays the current counter value.
 IncrementCounterView: Provides a button to increase the counter value.
 DecrementCounterView: Provides a button to decrease the counter value.
 Use @EnvironmentObject:
 Access counterValuewithin these views for shared data management.

 
 */
