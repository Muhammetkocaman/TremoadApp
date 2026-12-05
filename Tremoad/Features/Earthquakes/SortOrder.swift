//
//  SortOrder.swift
//  Tremoad
//
//  Created by Muhammet emin Kocaman on 5.12.2026.
//

import Foundation


enum SortOrder : CaseIterable {
    case nearest
    case newest

    var title : String  {
        switch self {
        case .newest:
            return "Newest"
        case .nearest :
            return "Nearest"
        }
    }
}
