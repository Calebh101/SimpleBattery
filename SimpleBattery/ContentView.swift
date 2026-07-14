//
//  ContentView.swift
//  SimpleBattery
//
//  Created by caleb on 7/14/26.
//

import SwiftUI
import SwiftData
import ServiceManagement

struct ContentView: View {
    static let width = 150.0
    static let height = 140.0

    @Environment(\.modelContext) private var modelContext
    @State private var launchAtLogin = SMAppService.mainApp.status == .enabled
    @AppStorage("percentSign") var showPercentSign = true

    var body: some View {
        VStack {
            Toggle("Show % symbol", isOn: $showPercentSign)
            Toggle("Launch at login", isOn: $launchAtLogin)
                .onChange(of: launchAtLogin) { old, new in
                    do {
                        if new {
                            try SMAppService.mainApp.register()
                        } else {
                            try SMAppService.mainApp.unregister()
                        }
                    } catch {
                        print("Failed: \(error)")
                    }
                }
            Spacer().frame(height: 10)
            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
            Spacer().frame(height: 15)
            Text("SimpleBattery V. \(version)").font(.system(.footnote))
        }
    }
}

#Preview {
    ContentView().frame(width: ContentView.width, height: ContentView.height)
}
