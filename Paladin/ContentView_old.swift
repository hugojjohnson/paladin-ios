////
////  ContentView.swift
////  Paladin
////
////  Created by Hugo Johnson on 24/8/2025.
////
//
//import SwiftUI
//
//import SwiftUI
//import FamilyControls
//import DeviceActivity
//import ManagedSettings
//import ManagedSettingsUI
//
//class ScreenTimeSelectAppsModel: ObservableObject {
//    @Published var activitySelection = FamilyActivitySelection()
//}
//
//struct ContentView: View {
//    @StateObject private var model = ScreenTimeSelectAppsModel()
//    @State private var pickerIsPresented = false
//    @State private var responseData: String = ""
//    
//    var body: some View {
//        VStack {
//            Image(systemName: "globe")
//                .imageScale(.large)
//                .foregroundStyle(.tint)
//            Text("Here is the response from the api:")
//            Text(responseData)
//
//            Button {
//                pickerIsPresented = true
//            } label: {
//                Text("Select Apps")
//            }
//            .familyActivityPicker(
//                isPresented: $pickerIsPresented,
//                selection: $model.activitySelection
//            )
//
//            Button {
//                applyBlocking()
//            } label: {
//                Text("Block Selected Apps")
//            }
//        }
//        .padding()
//        .onAppear {
//            requestPermission()
//            loadSelection()
//            fetchData()
//        }
//    }
//    
////    ===== Web logic =====
//    func fetchData() {
//        guard let url = URL(string: "https://catfact.ninja/fact") else { return }
//        
//        let task = URLSession.shared.dataTask(with: url) { data, response, error in
//            if let error = error {
//                print("Error: \(error.localizedDescription)")
//                return
//            }
//
//            if let data = data {
//                if let responseString = String(data: data, encoding: .utf8) {
//                    DispatchQueue.main.async {
//                        self.responseData = responseString
//                    }
//                }
//            }
//        }
//        
//        task.resume()
//    }
//    
////    ===== App selection logic =====
//    private func requestPermission() {
//        Task {
//            do {
//                try await AuthorizationCenter.shared.requestAuthorization(for: .individual)
//            } catch {
//                print("Permission request failed: \(error.localizedDescription)")
//            }
//        }
//    }
//    
//    private let userDefaultsKey = "activitySelectionKey"
//    private let encoder = JSONEncoder()
//    private let decoder = JSONDecoder()
//    
//    private func saveSelection() {
//        let defaults = UserDefaults.standard
//        if let encodedData = try? encoder.encode(model.activitySelection) {
//            defaults.set(encodedData, forKey: userDefaultsKey)
//        }
//    }
//    
//    private func loadSelection() {
//        let defaults = UserDefaults.standard
//        if let savedData = defaults.data(forKey: userDefaultsKey),
//           let decodedSelection = try? decoder.decode(FamilyActivitySelection.self, from: savedData) {
//            model.activitySelection = decodedSelection
//        }
//    }
//
//    private func applyBlocking() {
//        let tokenSet = model.activitySelection.applicationTokens
//        let socialStore = ManagedSettingsStore()
//        socialStore.shield.applications = tokenSet
//    }
//}
//
//#Preview {
//    ContentView()
//}
