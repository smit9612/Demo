import SwiftUI

struct CardBase<Content: View>: View {
    var content: () -> Content
    let cardBaseType: CardBaseType
    let cornerRadius: CGFloat

    init(
        cardBaseType: CardBaseType,
        cornerRadius: CGFloat = StyleGuide.Size.dp8,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.cardBaseType = cardBaseType
        self.cornerRadius = cornerRadius
        self.content = content
    }

    var body: some View {
        content()
            .cornerRadius(cornerRadius)
            .background {
                makeBackgroundView()
            }
    }

    private func makeBackgroundView() -> some View {
        Group {
            switch cardBaseType {
            case .elevated(let elevation):
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius).fill(.white)
                }
                .elevation(elevation)
            case .filledWithColor(let color):
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius).fill(color)
                }
            case .outlined:
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius).fill(.white)
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(Color(uiColor: StyleGuide.Color.lightGray), lineWidth: 1)
                }
            case .outlinedFilledWithColor(let color):
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius).fill(color)
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(Color(uiColor: StyleGuide.Color.lightGray), lineWidth: 1)
                }
            case .outlinedWithElevation(let elevation, let lineWidth):
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius).fill(.white)
                        .elevation(elevation)
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(Color(uiColor: StyleGuide.Color.lightGray), lineWidth: lineWidth)
                }
            case .bordered(let color, let lineWidth):
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius).fill(.white)
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .strokeBorder(color, lineWidth: lineWidth)
                }
            case .filled(let color):
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius).fill(color)
                }
            }
        }
    }
}

enum CardBaseType {
    case elevated(_ elevation: ElevationLevel = .low)
    case filledWithColor(color: Color)
    case outlined
    case outlinedFilledWithColor(color: Color)
    case outlinedWithElevation(_ elevation: ElevationLevel = .low, lineWidth: CGFloat = 1)
    case bordered(color: Color = Color(uiColor: StyleGuide.Color.newNeutralsLightGrey), lineWidth: CGFloat = 1)
    case filled(color: Color)
}

extension CardBaseType {
    var stringValue: String {
        switch self {
        case .elevated: return "elevated"
        case .filledWithColor: return "filledWithColor"
        case .outlined: return "outlined"
        case .outlinedFilledWithColor: return "outlinedFilledWithColor"
        case .outlinedWithElevation: return "outlinedWithElevation"
        case .bordered: return "bordered"
        case .filled: return "filled"
        }
    }
}

extension CardBaseType: Equatable {
    static func == (lhs: CardBaseType, rhs: CardBaseType) -> Bool {
        switch (lhs, rhs) {
        case (.outlinedFilledWithColor(let lhsColor), .outlinedFilledWithColor(let rhsColor)),
             (.filledWithColor(let lhsColor), .filledWithColor(let rhsColor)):
            return lhsColor == rhsColor
        case (.outlined, .outlined), (.elevated, .elevated):
            return true
        case (.outlinedWithElevation(let lhsElevation, let lhsLineWidth), .outlinedWithElevation(let rhsElevation, let rhsLineWidth)):
            return lhsElevation == rhsElevation && lhsLineWidth == rhsLineWidth
        case (.bordered(let lhsColor, let lhsLineWidth), .bordered(let rhsColor, let rhsLineWidth)):
            return lhsColor == rhsColor && lhsLineWidth == rhsLineWidth
        case (.filled(let lhsColor), .filled(let rhsColor)):
            return lhsColor == rhsColor
        default:
            return false
        }
    }
}

extension CardBaseType: Hashable {
    func hash(into hasher: inout Hasher) {
        switch self {
        case .outlined: hasher.combine(100)
        case .outlinedFilledWithColor: hasher.combine(200)
        case .elevated: hasher.combine(300)
        case .outlinedWithElevation: hasher.combine(400)
        case .bordered: hasher.combine(500)
        case .filled: hasher.combine(600)
        case .filledWithColor: hasher.combine(700)
        }
    }
}
