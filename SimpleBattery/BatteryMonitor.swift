//
//  BatteryMonitor.swift
//  SimpleBattery
//
//  Created by caleb on 7/14/26.
//

import IOKit.ps
import Combine

class BatteryMonitor: ObservableObject {
    static let shared = BatteryMonitor()
    private var source: CFRunLoopSource?
    @Published var percentage: Int?

    init() {
        update()
        let context = Unmanaged.passUnretained(self).toOpaque()
        
        source = IOPSNotificationCreateRunLoopSource({ ctx in
            let monitor = Unmanaged<BatteryMonitor>.fromOpaque(ctx!).takeUnretainedValue()
            monitor.update()
        }, context).takeRetainedValue()
        
        CFRunLoopAddSource(CFRunLoopGetCurrent(), source, .defaultMode)
    }

    private func update() {
        let snapshot = IOPSCopyPowerSourcesInfo().takeRetainedValue()
        let sources = IOPSCopyPowerSourcesList(snapshot).takeRetainedValue() as Array
        
        for ps in sources {
            if let info = IOPSGetPowerSourceDescription(snapshot, ps).takeUnretainedValue() as? [String: Any],
               let capacity = info[kIOPSCurrentCapacityKey] as? Int {
                percentage = capacity
            }
        }
    }
}
