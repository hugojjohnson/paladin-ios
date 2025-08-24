//
//  ContentView.swift
//  Paladin
//
//  Created by Hugo Johnson on 24/8/2025.
//

import SwiftUI
import FamilyControls
import DeviceActivity
import ManagedSettings
import ManagedSettingsUI


struct ContentView: View {
    @StateObject private var appData = AppData()
    
    var body: some View {
        VStack {
            if appData.isLoading {
                Text("Loading…")
            } else if let error = appData.error {
                Text("Error: \(error.localizedDescription)")
            } else if let result = appData.serverResult {
                UnfinishedView(data: result)
            } else {
                Text("No data yet")
            }
        }
        .task {
            await appData.fetchData()
        }
    }
}


#Preview {
    ContentView()
}
