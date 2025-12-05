//
//  ContentView.swift
//  AnimatedTabView
//
//  Created by Iqbal Alhadad on 04/12/25.
//

import SwiftUI

//Tab Items
enum AppTab: AnimatedTabSelectionProtocol {
    case call
    case notifications
    case settings
    
    var symbolImage: String {
        switch self {
        case .call: return "phone.down.waves.left.and.right"
        case .notifications: return "bell.badge"
        case .settings: return "gearshape.fill"
            
        }
    }
    
    var title: String {
        switch self {
        case .call: return "Call"
        case .notifications: return "Notifications"
        case .settings: return "Settings"
        }
    }
}

struct ContentView: View {
    @State private var activeTab: AppTab = .call
    var body: some View {
        AnimatedTabView(selection: $activeTab) {
            Tab.init(AppTab.call.title, systemImage: AppTab.call.symbolImage, value: .call) {
                Text("Call")
            }
            
            Tab.init(AppTab.notifications.title, systemImage: AppTab.notifications.symbolImage, value: .notifications){
                Text("Notifications")
            }
            Tab.init(AppTab.settings.title, systemImage: AppTab.settings.symbolImage, value: .settings){
                Text("Settings")
            }
        } effects: { tab in
            switch tab {
            case .call: [.bounce.up]
            case .notifications: [.wiggle]
            case .settings: [.rotate]
            }
        }
    }
}

#Preview {
    ContentView()
}
