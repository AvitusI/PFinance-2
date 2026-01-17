import Foundation
#if canImport(AppKit)
import AppKit
#endif
#if canImport(UIKit)
import UIKit
#endif
#if canImport(SwiftUI)
import SwiftUI
#endif
#if canImport(DeveloperToolsSupport)
import DeveloperToolsSupport
#endif

#if SWIFT_PACKAGE
private let resourceBundle = Foundation.Bundle.module
#else
private class ResourceBundleClass {}
private let resourceBundle = Foundation.Bundle(for: ResourceBundleClass.self)
#endif

// MARK: - Color Symbols -

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension DeveloperToolsSupport.ColorResource {

    /// The "AccentColor" asset catalog color resource.
    static let accent = DeveloperToolsSupport.ColorResource(name: "AccentColor", bundle: resourceBundle)

    /// The "Border" asset catalog color resource.
    static let border = DeveloperToolsSupport.ColorResource(name: "Border", bundle: resourceBundle)

    /// The "ExpenseCard" asset catalog color resource.
    static let expenseCard = DeveloperToolsSupport.ColorResource(name: "ExpenseCard", bundle: resourceBundle)

    /// The "Heading" asset catalog color resource.
    static let heading = DeveloperToolsSupport.ColorResource(name: "Heading", bundle: resourceBundle)

    /// The "IncomeCard" asset catalog color resource.
    static let incomeCard = DeveloperToolsSupport.ColorResource(name: "IncomeCard", bundle: resourceBundle)

    /// The "PrimaryButton" asset catalog color resource.
    static let primaryButton = DeveloperToolsSupport.ColorResource(name: "PrimaryButton", bundle: resourceBundle)

    /// The "SecondaryButton" asset catalog color resource.
    static let secondaryButton = DeveloperToolsSupport.ColorResource(name: "SecondaryButton", bundle: resourceBundle)

    /// The "Subheadline" asset catalog color resource.
    static let subheadline = DeveloperToolsSupport.ColorResource(name: "Subheadline", bundle: resourceBundle)

    /// The "TotalBalanceCard" asset catalog color resource.
    static let totalBalanceCard = DeveloperToolsSupport.ColorResource(name: "TotalBalanceCard", bundle: resourceBundle)

}

// MARK: - Image Symbols -

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension DeveloperToolsSupport.ImageResource {

    /// The "payment-detail" asset catalog image resource.
    static let paymentDetail = DeveloperToolsSupport.ImageResource(name: "payment-detail", bundle: resourceBundle)

}

// MARK: - Color Symbol Extensions -

#if canImport(AppKit)
@available(macOS 14.0, *)
@available(macCatalyst, unavailable)
extension AppKit.NSColor {

    /// The "AccentColor" asset catalog color.
    static var accent: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .accent)
#else
        .init()
#endif
    }

    /// The "Border" asset catalog color.
    static var border: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .border)
#else
        .init()
#endif
    }

    /// The "ExpenseCard" asset catalog color.
    static var expenseCard: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .expenseCard)
#else
        .init()
#endif
    }

    /// The "Heading" asset catalog color.
    static var heading: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .heading)
#else
        .init()
#endif
    }

    /// The "IncomeCard" asset catalog color.
    static var incomeCard: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .incomeCard)
#else
        .init()
#endif
    }

    /// The "PrimaryButton" asset catalog color.
    static var primaryButton: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .primaryButton)
#else
        .init()
#endif
    }

    /// The "SecondaryButton" asset catalog color.
    static var secondaryButton: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .secondaryButton)
#else
        .init()
#endif
    }

    /// The "Subheadline" asset catalog color.
    static var subheadline: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .subheadline)
#else
        .init()
#endif
    }

    /// The "TotalBalanceCard" asset catalog color.
    static var totalBalanceCard: AppKit.NSColor {
#if !targetEnvironment(macCatalyst)
        .init(resource: .totalBalanceCard)
#else
        .init()
#endif
    }

}
#endif

#if canImport(UIKit)
@available(iOS 17.0, tvOS 17.0, *)
@available(watchOS, unavailable)
extension UIKit.UIColor {

    /// The "AccentColor" asset catalog color.
    static var accent: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .accent)
#else
        .init()
#endif
    }

    /// The "Border" asset catalog color.
    static var border: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .border)
#else
        .init()
#endif
    }

    /// The "ExpenseCard" asset catalog color.
    static var expenseCard: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .expenseCard)
#else
        .init()
#endif
    }

    /// The "Heading" asset catalog color.
    static var heading: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .heading)
#else
        .init()
#endif
    }

    /// The "IncomeCard" asset catalog color.
    static var incomeCard: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .incomeCard)
#else
        .init()
#endif
    }

    /// The "PrimaryButton" asset catalog color.
    static var primaryButton: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .primaryButton)
#else
        .init()
#endif
    }

    /// The "SecondaryButton" asset catalog color.
    static var secondaryButton: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .secondaryButton)
#else
        .init()
#endif
    }

    /// The "Subheadline" asset catalog color.
    static var subheadline: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .subheadline)
#else
        .init()
#endif
    }

    /// The "TotalBalanceCard" asset catalog color.
    static var totalBalanceCard: UIKit.UIColor {
#if !os(watchOS)
        .init(resource: .totalBalanceCard)
#else
        .init()
#endif
    }

}
#endif

#if canImport(SwiftUI)
@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension SwiftUI.Color {

    /// The "AccentColor" asset catalog color.
    static var accent: SwiftUI.Color { .init(.accent) }

    /// The "Border" asset catalog color.
    static var border: SwiftUI.Color { .init(.border) }

    /// The "ExpenseCard" asset catalog color.
    static var expenseCard: SwiftUI.Color { .init(.expenseCard) }

    /// The "Heading" asset catalog color.
    static var heading: SwiftUI.Color { .init(.heading) }

    /// The "IncomeCard" asset catalog color.
    static var incomeCard: SwiftUI.Color { .init(.incomeCard) }

    /// The "PrimaryButton" asset catalog color.
    static var primaryButton: SwiftUI.Color { .init(.primaryButton) }

    /// The "SecondaryButton" asset catalog color.
    static var secondaryButton: SwiftUI.Color { .init(.secondaryButton) }

    /// The "Subheadline" asset catalog color.
    static var subheadline: SwiftUI.Color { .init(.subheadline) }

    /// The "TotalBalanceCard" asset catalog color.
    static var totalBalanceCard: SwiftUI.Color { .init(.totalBalanceCard) }

}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension SwiftUI.ShapeStyle where Self == SwiftUI.Color {

    /// The "AccentColor" asset catalog color.
    static var accent: SwiftUI.Color { .init(.accent) }

    /// The "Border" asset catalog color.
    static var border: SwiftUI.Color { .init(.border) }

    /// The "ExpenseCard" asset catalog color.
    static var expenseCard: SwiftUI.Color { .init(.expenseCard) }

    /// The "Heading" asset catalog color.
    static var heading: SwiftUI.Color { .init(.heading) }

    /// The "IncomeCard" asset catalog color.
    static var incomeCard: SwiftUI.Color { .init(.incomeCard) }

    /// The "PrimaryButton" asset catalog color.
    static var primaryButton: SwiftUI.Color { .init(.primaryButton) }

    /// The "SecondaryButton" asset catalog color.
    static var secondaryButton: SwiftUI.Color { .init(.secondaryButton) }

    /// The "Subheadline" asset catalog color.
    static var subheadline: SwiftUI.Color { .init(.subheadline) }

    /// The "TotalBalanceCard" asset catalog color.
    static var totalBalanceCard: SwiftUI.Color { .init(.totalBalanceCard) }

}
#endif

// MARK: - Image Symbol Extensions -

#if canImport(AppKit)
@available(macOS 14.0, *)
@available(macCatalyst, unavailable)
extension AppKit.NSImage {

    /// The "payment-detail" asset catalog image.
    static var paymentDetail: AppKit.NSImage {
#if !targetEnvironment(macCatalyst)
        .init(resource: .paymentDetail)
#else
        .init()
#endif
    }

}
#endif

#if canImport(UIKit)
@available(iOS 17.0, tvOS 17.0, *)
@available(watchOS, unavailable)
extension UIKit.UIImage {

    /// The "payment-detail" asset catalog image.
    static var paymentDetail: UIKit.UIImage {
#if !os(watchOS)
        .init(resource: .paymentDetail)
#else
        .init()
#endif
    }

}
#endif

// MARK: - Thinnable Asset Support -

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
@available(watchOS, unavailable)
extension DeveloperToolsSupport.ColorResource {

    private init?(thinnableName: Swift.String, bundle: Foundation.Bundle) {
#if canImport(AppKit) && os(macOS)
        if AppKit.NSColor(named: NSColor.Name(thinnableName), bundle: bundle) != nil {
            self.init(name: thinnableName, bundle: bundle)
        } else {
            return nil
        }
#elseif canImport(UIKit) && !os(watchOS)
        if UIKit.UIColor(named: thinnableName, in: bundle, compatibleWith: nil) != nil {
            self.init(name: thinnableName, bundle: bundle)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}

#if canImport(AppKit)
@available(macOS 14.0, *)
@available(macCatalyst, unavailable)
extension AppKit.NSColor {

    private convenience init?(thinnableResource: DeveloperToolsSupport.ColorResource?) {
#if !targetEnvironment(macCatalyst)
        if let resource = thinnableResource {
            self.init(resource: resource)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}
#endif

#if canImport(UIKit)
@available(iOS 17.0, tvOS 17.0, *)
@available(watchOS, unavailable)
extension UIKit.UIColor {

    private convenience init?(thinnableResource: DeveloperToolsSupport.ColorResource?) {
#if !os(watchOS)
        if let resource = thinnableResource {
            self.init(resource: resource)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}
#endif

#if canImport(SwiftUI)
@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension SwiftUI.Color {

    private init?(thinnableResource: DeveloperToolsSupport.ColorResource?) {
        if let resource = thinnableResource {
            self.init(resource)
        } else {
            return nil
        }
    }

}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension SwiftUI.ShapeStyle where Self == SwiftUI.Color {

    private init?(thinnableResource: DeveloperToolsSupport.ColorResource?) {
        if let resource = thinnableResource {
            self.init(resource)
        } else {
            return nil
        }
    }

}
#endif

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
@available(watchOS, unavailable)
extension DeveloperToolsSupport.ImageResource {

    private init?(thinnableName: Swift.String, bundle: Foundation.Bundle) {
#if canImport(AppKit) && os(macOS)
        if bundle.image(forResource: NSImage.Name(thinnableName)) != nil {
            self.init(name: thinnableName, bundle: bundle)
        } else {
            return nil
        }
#elseif canImport(UIKit) && !os(watchOS)
        if UIKit.UIImage(named: thinnableName, in: bundle, compatibleWith: nil) != nil {
            self.init(name: thinnableName, bundle: bundle)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}

#if canImport(AppKit)
@available(macOS 14.0, *)
@available(macCatalyst, unavailable)
extension AppKit.NSImage {

    private convenience init?(thinnableResource: DeveloperToolsSupport.ImageResource?) {
#if !targetEnvironment(macCatalyst)
        if let resource = thinnableResource {
            self.init(resource: resource)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}
#endif

#if canImport(UIKit)
@available(iOS 17.0, tvOS 17.0, *)
@available(watchOS, unavailable)
extension UIKit.UIImage {

    private convenience init?(thinnableResource: DeveloperToolsSupport.ImageResource?) {
#if !os(watchOS)
        if let resource = thinnableResource {
            self.init(resource: resource)
        } else {
            return nil
        }
#else
        return nil
#endif
    }

}
#endif

