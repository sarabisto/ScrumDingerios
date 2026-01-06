/*
 See LICENSE folder for this sample’s licensing information.
 */

import SwiftUI

public enum Theme: String, CaseIterable, Identifiable, Codable {

    case darkBrown
    case lightBrown
    case green
    case gray
    case darkGreen
    case darkerGreen
    case cream

    
    public var accentColor: Color {
        switch self {
        case .lightBrown, .darkBrown, .green, .gray, .darkGreen, .darkerGreen, .cream: return .black
        }
    }
    public var white: Color{
        return .white
    }
    public var black: Color{
        return .black
    }
    public var textColor: Color{
        switch self {
        case .lightBrown, .green, .gray, .cream: return .black
        case .darkBrown, .darkGreen, .darkerGreen: return .white
        }
    }
    public var mainColor: Color {
        Color(rawValue, bundle: .module)
    }
    public var name: String {
        rawValue.capitalized
    }
    public var id: String {
        name
    }
}
