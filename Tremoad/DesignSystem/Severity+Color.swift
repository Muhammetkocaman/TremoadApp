//
//  Severity+Color.swift
//  Tremoad
//
//  Created by Muhammet emin Kocaman on 2.12.2026.
//

import SwiftUI


extension Severity {
    var color : Color {
        switch self {
        case .minor:
            return .green
        case .moderate:
            return .yellow
        case .strong:
            return .orange
        case .major:
            return .red

        }
    }

}
