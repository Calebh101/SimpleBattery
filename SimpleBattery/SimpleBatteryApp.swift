//
//  SimpleBatteryApp.swift
//  SimpleBattery
//
//  Created by caleb on 7/14/26.
//

import SwiftUI
import SwiftData
import IOKit.ps

let version = "1.0.0A"
var powerSourceRunLoopSource: CFRunLoopSource?

@main
struct SimpleBatteryApp: App {
    @ObservedObject var battery = BatteryMonitor.shared
    
    @AppStorage("percentSign") var showPercentSign = true

    var body: some Scene {
        MenuBarExtra {
            ContentView()
                .frame(width: ContentView.width, height: ContentView.height)
        } label: {
            if let percent = battery.percentage {
                Text("\(percent)\(showPercentSign ? "%" : "")")
            } else {
                Image(systemName: "")
            }
        }
        .menuBarExtraStyle(.window)
    }
}
