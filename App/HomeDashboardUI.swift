import UIKit

/// Shared colours for the dashboard shell. The dark appearance follows the reference
/// design (deep navy background + glass cards); the light appearance keeps the same
/// layout with a softer daylight palette instead of forcing dark mode.
enum HomePalette {
    static let backgroundTop = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.055, green: 0.075, blue: 0.125, alpha: 1)
            : UIColor(red: 0.91, green: 0.94, blue: 1.00, alpha: 1)
    }
    static let backgroundBottom = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.020, green: 0.025, blue: 0.045, alpha: 1)
            : UIColor(red: 0.97, green: 0.98, blue: 1.00, alpha: 1)
    }
    static let glow = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.22, green: 0.38, blue: 0.85, alpha: 1)
            : UIColor(red: 0.45, green: 0.62, blue: 1.00, alpha: 1)
    }
    static let cardTop = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.145, green: 0.165, blue: 0.205, alpha: 0.94)
            : UIColor(red: 1.00, green: 1.00, blue: 1.00, alpha: 0.96)
    }
    static let cardBottom = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.075, green: 0.085, blue: 0.110, alpha: 0.96)
            : UIColor(red: 0.95, green: 0.97, blue: 1.00, alpha: 0.96)
    }
    static let cardBorder = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(white: 1.0, alpha: 0.10)
            : UIColor(red: 0.20, green: 0.32, blue: 0.62, alpha: 0.12)
    }
    static let primaryText = UIColor { trait in
        trait.userInterfaceStyle == .dark ? UIColor(white: 0.98, alpha: 1) : UIColor(red: 0.08, green: 0.11, blue: 0.20, alpha: 1)
    }
    static let secondaryText = UIColor { trait in
        trait.userInterfaceStyle == .dark ? UIColor(white: 0.74, alpha: 1) : UIColor(red: 0.34, green: 0.40, blue: 0.54, alpha: 1)
    }
    static let tertiaryText = UIColor { trait in
        trait.userInterfaceStyle == .dark ? UIColor(white: 0.55, alpha: 1) : UIColor(red: 0.48, green: 0.54, blue: 0.66, alpha: 1)
    }
    static let accent = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.62, green: 0.75, blue: 1.00, alpha: 1)
            : UIColor(red: 0.22, green: 0.40, blue: 0.95, alpha: 1)
    }
    static let accentStrong = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.45, green: 0.62, blue: 1.00, alpha: 1)
            : UIColor(red: 0.15, green: 0.32, blue: 0.88, alpha: 1)
    }
    static let greeting = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.83, green: 0.89, blue: 1.00, alpha: 1)
            : UIColor(red: 0.16, green: 0.26, blue: 0.58, alpha: 1)
    }
    static let pillBackground = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(white: 1.0, alpha: 0.08)
            : UIColor(red: 0.22, green: 0.36, blue: 0.72, alpha: 0.08)
    }
    static let statusGreen = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.44, green: 0.94, blue: 0.68, alpha: 1)
            : UIColor(red: 0.10, green: 0.68, blue: 0.40, alpha: 1)
    }
    static let statusOrange = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 1.00, green: 0.72, blue: 0.40, alpha: 1)
            : UIColor(red: 0.82, green: 0.42, blue: 0.08, alpha: 1)
    }
    static let tabSelectedBackground = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.32, green: 0.42, blue: 0.72, alpha: 0.72)
            : UIColor(red: 0.20, green: 0.36, blue: 0.86, alpha: 0.14)
    }
    static let tabSelectedBorder = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.58, green: 0.70, blue: 1.00, alpha: 0.45)
            : UIColor(red: 0.20, green: 0.36, blue: 0.86, alpha: 0.28)
    }
}

final class DashboardBackgroundView: UIView {
    private let baseLayer = CAGradientLayer()
    private let topGlow = CAGradientLayer()
    private let bottomGlow = CAGradientLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        isUserInteractionEnabled = false
        translatesAutoresizingMaskIntoConstraints = false
        baseLayer.startPoint = CGPoint(x: 0.5, y: 0)
        baseLayer.endPoint = CGPoint(x: 0.5, y: 1)
        layer.addSublayer(baseLayer)

        for glow in [topGlow, bottomGlow] {
            glow.type = .radial
            glow.startPoint = CGPoint(x: 0.5, y: 0.5)
            glow.endPoint = CGPoint(x: 1.0, y: 1.0)
            glow.locations = [0, 0.55, 1]
            layer.addSublayer(glow)
        }
        updateColors()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    override func layoutSubviews() {
        super.layoutSubviews()
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        baseLayer.frame = bounds
        topGlow.frame = CGRect(x: -bounds.width * 0.25, y: -bounds.height * 0.16,
                               width: bounds.width * 1.5, height: bounds.height * 0.62)
        bottomGlow.frame = CGRect(x: bounds.width * 0.15, y: bounds.height * 0.52,
                                  width: bounds.width * 1.15, height: bounds.height * 0.56)
        CATransaction.commit()
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        updateColors()
        setNeedsLayout()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        updateColors()
    }

    private func updateColors() {
        baseLayer.colors = [HomePalette.backgroundTop.resolvedColor(with: traitCollection).cgColor,
                            HomePalette.backgroundBottom.resolvedColor(with: traitCollection).cgColor]
        let glow = HomePalette.glow.resolvedColor(with: traitCollection)
        topGlow.colors = [glow.withAlphaComponent(traitCollection.userInterfaceStyle == .dark ? 0.34 : 0.20).cgColor,
                          glow.withAlphaComponent(0.05).cgColor,
                          UIColor.clear.cgColor]
        bottomGlow.colors = [glow.withAlphaComponent(traitCollection.userInterfaceStyle == .dark ? 0.16 : 0.10).cgColor,
                             glow.withAlphaComponent(0.03).cgColor,
                             UIColor.clear.cgColor]
    }
}

final class GlassCardView: UIView {
    private let gradientLayer = CAGradientLayer()
    private let borderLayer = CAShapeLayer()
    private let corner: CGFloat

    init(cornerRadius: CGFloat = 28) {
        self.corner = cornerRadius
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        layer.cornerRadius = cornerRadius
        layer.cornerCurve = .continuous
        layer.masksToBounds = true
        gradientLayer.startPoint = CGPoint(x: 0.05, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.95, y: 1)
        layer.addSublayer(gradientLayer)
        borderLayer.fillColor = UIColor.clear.cgColor
        borderLayer.lineWidth = 1
        layer.addSublayer(borderLayer)
        updateColors()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
        borderLayer.path = UIBezierPath(roundedRect: bounds.insetBy(dx: 0.5, dy: 0.5), cornerRadius: corner).cgPath
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        updateColors()
        setNeedsLayout()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        updateColors()
    }

    private func updateColors() {
        let trait = traitCollection
        gradientLayer.colors = [HomePalette.cardTop.resolvedColor(with: trait).cgColor,
                                HomePalette.cardBottom.resolvedColor(with: trait).cgColor]
        borderLayer.strokeColor = HomePalette.cardBorder.resolvedColor(with: trait).cgColor
    }
}

/// A capsule action button with the light-blue gradient used by the quick-connect card.
final class PrimaryPillButton: UIButton {
    private let gradientLayer = CAGradientLayer()
    private let iconView = UIImageView()
    private let actionLabel = UILabel()
    private var symbolName = "bolt.fill"

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        translatesAutoresizingMaskIntoConstraints = false
        layer.cornerRadius = 30
        layer.cornerCurve = .continuous
        layer.masksToBounds = true
        gradientLayer.startPoint = CGPoint(x: 0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1, y: 0.5)
        layer.insertSublayer(gradientLayer, at: 0)

        iconView.contentMode = .scaleAspectFit
        iconView.tintColor = HomePalette.accent
        iconView.translatesAutoresizingMaskIntoConstraints = false
        actionLabel.font = .systemFont(ofSize: 17, weight: .bold)
        actionLabel.adjustsFontSizeToFitWidth = true
        actionLabel.minimumScaleFactor = 0.72
        actionLabel.numberOfLines = 1
        actionLabel.textAlignment = .center
        actionLabel.translatesAutoresizingMaskIntoConstraints = false
        iconView.setContentHuggingPriority(.required, for: .horizontal)
        iconView.setContentCompressionResistancePriority(.required, for: .horizontal)

        let stack = UIStackView(arrangedSubviews: [iconView, actionLabel])
        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 10
        stack.isUserInteractionEnabled = false
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        NSLayoutConstraint.activate([
            heightAnchor.constraint(greaterThanOrEqualToConstant: 60),
            stack.centerXAnchor.constraint(equalTo: centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: centerYAnchor),
            stack.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: 18),
            stack.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -18),
            iconView.widthAnchor.constraint(equalToConstant: 22),
            iconView.heightAnchor.constraint(equalToConstant: 22)
        ])
        titleLabel?.isHidden = true
        accessibilityTraits = .button
        setSymbol(symbolName)
        updateColors()
    }

    override var isEnabled: Bool {
        didSet { alpha = isEnabled ? (isHighlighted ? 0.82 : 1) : 0.45 }
    }

    override var isHighlighted: Bool {
        didSet { alpha = isEnabled ? (isHighlighted ? 0.82 : 1) : 0.45 }
    }

    override func setTitle(_ title: String?, for state: UIControl.State) {
        actionLabel.text = title
        accessibilityLabel = title
    }

    func setSymbol(_ name: String) {
        symbolName = name
        iconView.image = UIImage(systemName: name, withConfiguration: UIImage.SymbolConfiguration(pointSize: 17, weight: .bold))
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        updateColors()
        setNeedsLayout()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        updateColors()
    }

    private func updateColors() {
        let trait = traitCollection
        let dark = trait.userInterfaceStyle == .dark
        if dark {
            gradientLayer.colors = [UIColor(red: 0.94, green: 0.97, blue: 1.00, alpha: 1).cgColor,
                                    UIColor(red: 0.66, green: 0.77, blue: 1.00, alpha: 1).cgColor]
            actionLabel.textColor = UIColor(red: 0.05, green: 0.09, blue: 0.22, alpha: 1)
            iconView.tintColor = UIColor(red: 0.05, green: 0.09, blue: 0.22, alpha: 1)
        } else {
            gradientLayer.colors = [UIColor(red: 0.20, green: 0.42, blue: 0.98, alpha: 1).cgColor,
                                    UIColor(red: 0.42, green: 0.50, blue: 0.98, alpha: 1).cgColor]
            actionLabel.textColor = .white
            iconView.tintColor = .white
        }
    }
}

final class DashboardTabBar: UIView {
    private let blurView = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterial))
    private let itemStack = UIStackView()
    private var itemViews: [DashboardTabItem] = []
    var onSelect: ((Int) -> Void)?
    var selectedIndex = 0 {
        didSet { updateSelection() }
    }

    init(items: [(title: String, symbol: String)]) {
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        layer.cornerRadius = 35
        layer.cornerCurve = .continuous
        layer.masksToBounds = true
        layer.borderWidth = 1
        layer.borderColor = HomePalette.cardBorder.resolvedColor(with: traitCollection).cgColor

        blurView.translatesAutoresizingMaskIntoConstraints = false
        blurView.isUserInteractionEnabled = false
        addSubview(blurView)
        NSLayoutConstraint.activate([
            blurView.leadingAnchor.constraint(equalTo: leadingAnchor),
            blurView.trailingAnchor.constraint(equalTo: trailingAnchor),
            blurView.topAnchor.constraint(equalTo: topAnchor),
            blurView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        itemStack.axis = .horizontal
        itemStack.distribution = .fillEqually
        itemStack.alignment = .fill
        itemStack.spacing = 4
        itemStack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(itemStack)
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 70),
            itemStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 6),
            itemStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -6),
            itemStack.topAnchor.constraint(equalTo: topAnchor, constant: 5),
            itemStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -5)
        ])

        for (index, item) in items.enumerated() {
            let view = DashboardTabItem(title: item.title, symbol: item.symbol)
            view.addAction(UIAction { [weak self] _ in
                self?.onSelect?(index)
            }, for: .touchUpInside)
            itemViews.append(view)
            itemStack.addArrangedSubview(view)
        }
        updateSelection()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        layer.borderColor = HomePalette.cardBorder.resolvedColor(with: traitCollection).cgColor
        updateSelection()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        layer.borderColor = HomePalette.cardBorder.resolvedColor(with: traitCollection).cgColor
    }

    private func updateSelection() {
        for (index, view) in itemViews.enumerated() {
            view.isSelected = index == selectedIndex
        }
    }
}

private final class DashboardTabItem: UIControl {
    private let iconView = UIImageView()
    private let titleLabel = UILabel()
    private let pill = UIView()

    init(title: String, symbol: String) {
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        pill.translatesAutoresizingMaskIntoConstraints = false
        pill.isUserInteractionEnabled = false
        pill.layer.cornerRadius = 21
        pill.layer.cornerCurve = .continuous
        pill.layer.borderWidth = 1
        addSubview(pill)

        iconView.image = UIImage(systemName: symbol, withConfiguration: UIImage.SymbolConfiguration(pointSize: 20, weight: .semibold))
        iconView.contentMode = .scaleAspectFit
        iconView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 12, weight: .semibold)
        titleLabel.textAlignment = .center
        titleLabel.adjustsFontSizeToFitWidth = true
        titleLabel.minimumScaleFactor = 0.75
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        let stack = UIStackView(arrangedSubviews: [iconView, titleLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 4
        stack.isUserInteractionEnabled = false
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        NSLayoutConstraint.activate([
            pill.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 2),
            pill.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -2),
            pill.topAnchor.constraint(equalTo: topAnchor),
            pill.bottomAnchor.constraint(equalTo: bottomAnchor),
            stack.centerXAnchor.constraint(equalTo: centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 24),
            iconView.heightAnchor.constraint(equalToConstant: 24)
        ])
        accessibilityLabel = title
        accessibilityTraits = .button
        updateAppearance()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    override var isSelected: Bool {
        didSet { updateAppearance() }
    }

    override var isHighlighted: Bool {
        didSet { alpha = isHighlighted ? 0.75 : 1 }
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        updateAppearance()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        updateAppearance()
    }

    private func updateAppearance() {
        let trait = traitCollection
        if isSelected {
            pill.backgroundColor = HomePalette.tabSelectedBackground.resolvedColor(with: trait)
            pill.layer.borderColor = HomePalette.tabSelectedBorder.resolvedColor(with: trait).cgColor
            iconView.tintColor = HomePalette.accent.resolvedColor(with: trait)
            titleLabel.textColor = HomePalette.primaryText.resolvedColor(with: trait)
            accessibilityTraits.insert(.selected)
        } else {
            pill.backgroundColor = .clear
            pill.layer.borderColor = UIColor.clear.cgColor
            iconView.tintColor = HomePalette.secondaryText.resolvedColor(with: trait)
            titleLabel.textColor = HomePalette.secondaryText.resolvedColor(with: trait)
            accessibilityTraits.remove(.selected)
        }
    }
}

/// Live status label that lets the dashboard update its status dot and action button
/// whenever existing business logic assigns a new status string.
final class HomeStatusLabel: UILabel {
    var onTextChange: ((String?) -> Void)?
    override var text: String? {
        didSet {
            guard text != oldValue else { return }
            onTextChange?(text)
        }
    }
}

/// Vehicle hero artwork. Prefer a bundled/official vehicle image (`vehicle-hero.png`
/// in App/Support or an asset named `vehicle-hero`); otherwise draw a built-in scooter.
final class VehicleArtView: UIView {
    private let imageView = UIImageView()
    private var heroImage: UIImage?

    override init(frame: CGRect) {
        super.init(frame: frame)
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .clear
        isOpaque = false
        contentMode = .redraw
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.isHidden = true
        addSubview(imageView)
        NSLayoutConstraint.activate([
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    func setImage(_ image: UIImage?) {
        heroImage = image
        imageView.image = image
        imageView.isHidden = image == nil
        setNeedsDisplay()
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        setNeedsDisplay()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        setNeedsDisplay()
    }

    override func draw(_ rect: CGRect) {
        guard heroImage == nil, let ctx = UIGraphicsGetCurrentContext() else { return }
        // Crop the drawing canvas to the scooter bounds so it fills the hero area.
        let design = CGSize(width: 280, height: 200)
        let scale = min(bounds.width / design.width, bounds.height / design.height)
        guard scale > 0 else { return }
        ctx.saveGState()
        ctx.translateBy(x: (bounds.width - design.width * scale) / 2 - 25 * scale,
                        y: (bounds.height - design.height * scale) / 2 - 19 * scale)
        ctx.scaleBy(x: scale, y: scale)
        drawScooter(in: ctx)
        ctx.restoreGState()
    }

    private func drawScooter(in ctx: CGContext) {
        func gradientFill(_ path: UIBezierPath, _ colors: [UIColor], _ start: CGPoint, _ end: CGPoint) {
            ctx.saveGState()
            path.addClip()
            let locations: [CGFloat] = colors.count <= 2 ? [0, 1] : colors.enumerated().map { index, _ in
                CGFloat(index) / CGFloat(max(1, colors.count - 1))
            }
            if let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                                         colors: colors.map(\.cgColor) as CFArray,
                                         locations: locations) {
                ctx.drawLinearGradient(gradient, start: start, end: end, options: [])
            }
            ctx.restoreGState()
        }
        func wheel(center: CGPoint, radius: CGFloat) {
            let tireRect = CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2)
            let tire = UIBezierPath(ovalIn: tireRect)
            gradientFill(tire, [UIColor(white: 0.16, alpha: 1), UIColor(white: 0.035, alpha: 1)],
                         CGPoint(x: center.x, y: center.y - radius), CGPoint(x: center.x, y: center.y + radius))
            let rimRect = tireRect.insetBy(dx: 9, dy: 9)
            let rim = UIBezierPath(ovalIn: rimRect)
            gradientFill(rim, [UIColor(red: 0.48, green: 0.55, blue: 0.68, alpha: 1), UIColor(red: 0.16, green: 0.20, blue: 0.29, alpha: 1)],
                         CGPoint(x: center.x - radius, y: center.y - radius), CGPoint(x: center.x + radius, y: center.y + radius))
            let hub = UIBezierPath(ovalIn: tireRect.insetBy(dx: 20, dy: 20))
            UIColor(red: 0.68, green: 0.76, blue: 0.90, alpha: 1).setFill()
            hub.fill()
            let spoke = UIBezierPath()
            for index in 0..<6 {
                let angle = CGFloat(index) * .pi / 3
                spoke.move(to: center)
                spoke.addLine(to: CGPoint(x: center.x + CGFloat(cos(Double(angle))) * (radius - 20),
                                          y: center.y + CGFloat(sin(Double(angle))) * (radius - 20)))
            }
            UIColor(red: 0.10, green: 0.13, blue: 0.20, alpha: 0.9).setStroke()
            spoke.lineWidth = 3
            spoke.stroke()
            let cap = UIBezierPath(ovalIn: tireRect.insetBy(dx: radius - 8, dy: radius - 8))
            UIColor(red: 0.12, green: 0.15, blue: 0.23, alpha: 1).setFill()
            cap.fill()
        }

        // Ground shadow
        let shadow = UIBezierPath(ovalIn: CGRect(x: 30, y: 196, width: 270, height: 16))
        UIColor.black.withAlphaComponent(traitCollection.userInterfaceStyle == .dark ? 0.38 : 0.18).setFill()
        shadow.fill()

        wheel(center: CGPoint(x: 72, y: 166), radius: 33)
        wheel(center: CGPoint(x: 250, y: 166), radius: 33)

        // Front fork
        let fork = UIBezierPath()
        fork.move(to: CGPoint(x: 98, y: 108))
        fork.addLine(to: CGPoint(x: 72, y: 166))
        UIColor(red: 0.56, green: 0.63, blue: 0.76, alpha: 1).setStroke()
        fork.lineWidth = 7
        fork.lineCapStyle = .round
        fork.stroke()

        // Rear swing arm / exhaust
        let exhaust = UIBezierPath(roundedRect: CGRect(x: 210, y: 166, width: 56, height: 14), cornerRadius: 7)
        gradientFill(exhaust, [UIColor(red: 0.50, green: 0.57, blue: 0.70, alpha: 1), UIColor(red: 0.15, green: 0.18, blue: 0.26, alpha: 1)],
                     CGPoint(x: 210, y: 166), CGPoint(x: 266, y: 180))

        // Main body / fairing
        let body = UIBezierPath()
        body.move(to: CGPoint(x: 42, y: 118))
        body.addCurve(to: CGPoint(x: 78, y: 74), controlPoint1: CGPoint(x: 48, y: 92), controlPoint2: CGPoint(x: 62, y: 77))
        body.addCurve(to: CGPoint(x: 108, y: 90), controlPoint1: CGPoint(x: 90, y: 72), controlPoint2: CGPoint(x: 104, y: 78))
        body.addCurve(to: CGPoint(x: 122, y: 142), controlPoint1: CGPoint(x: 114, y: 106), controlPoint2: CGPoint(x: 118, y: 126))
        body.addLine(to: CGPoint(x: 188, y: 148))
        body.addCurve(to: CGPoint(x: 220, y: 118), controlPoint1: CGPoint(x: 204, y: 148), controlPoint2: CGPoint(x: 208, y: 128))
        body.addCurve(to: CGPoint(x: 286, y: 106), controlPoint1: CGPoint(x: 240, y: 108), controlPoint2: CGPoint(x: 264, y: 100))
        body.addCurve(to: CGPoint(x: 280, y: 146), controlPoint1: CGPoint(x: 298, y: 118), controlPoint2: CGPoint(x: 294, y: 136))
        body.addCurve(to: CGPoint(x: 214, y: 160), controlPoint1: CGPoint(x: 264, y: 154), controlPoint2: CGPoint(x: 238, y: 154))
        body.addCurve(to: CGPoint(x: 150, y: 168), controlPoint1: CGPoint(x: 196, y: 166), controlPoint2: CGPoint(x: 174, y: 168))
        body.addLine(to: CGPoint(x: 112, y: 158))
        body.addCurve(to: CGPoint(x: 60, y: 152), controlPoint1: CGPoint(x: 92, y: 158), controlPoint2: CGPoint(x: 74, y: 158))
        body.close()
        gradientFill(body,
                     [UIColor(red: 0.32, green: 0.37, blue: 0.47, alpha: 1),
                      UIColor(red: 0.12, green: 0.15, blue: 0.21, alpha: 1),
                      UIColor(red: 0.05, green: 0.07, blue: 0.11, alpha: 1)],
                     CGPoint(x: 60, y: 80), CGPoint(x: 240, y: 180))

        // Rear side panel
        let rearPanel = UIBezierPath()
        rearPanel.move(to: CGPoint(x: 196, y: 118))
        rearPanel.addCurve(to: CGPoint(x: 282, y: 108), controlPoint1: CGPoint(x: 220, y: 110), controlPoint2: CGPoint(x: 252, y: 104))
        rearPanel.addCurve(to: CGPoint(x: 270, y: 142), controlPoint1: CGPoint(x: 290, y: 118), controlPoint2: CGPoint(x: 282, y: 134))
        rearPanel.addCurve(to: CGPoint(x: 212, y: 150), controlPoint1: CGPoint(x: 250, y: 146), controlPoint2: CGPoint(x: 230, y: 148))
        rearPanel.close()
        gradientFill(rearPanel,
                     [UIColor(red: 0.22, green: 0.28, blue: 0.38, alpha: 1),
                      UIColor(red: 0.08, green: 0.10, blue: 0.16, alpha: 1)],
                     CGPoint(x: 200, y: 105), CGPoint(x: 270, y: 150))

        // Seat
        let seat = UIBezierPath()
        seat.move(to: CGPoint(x: 140, y: 104))
        seat.addCurve(to: CGPoint(x: 250, y: 92), controlPoint1: CGPoint(x: 176, y: 94), controlPoint2: CGPoint(x: 216, y: 88))
        seat.addCurve(to: CGPoint(x: 270, y: 102), controlPoint1: CGPoint(x: 260, y: 92), controlPoint2: CGPoint(x: 268, y: 96))
        seat.addCurve(to: CGPoint(x: 250, y: 112), controlPoint1: CGPoint(x: 270, y: 108), controlPoint2: CGPoint(x: 262, y: 112))
        seat.addLine(to: CGPoint(x: 152, y: 118))
        seat.addCurve(to: CGPoint(x: 140, y: 104), controlPoint1: CGPoint(x: 144, y: 114), controlPoint2: CGPoint(x: 140, y: 110))
        seat.close()
        gradientFill(seat, [UIColor(red: 0.20, green: 0.23, blue: 0.30, alpha: 1), UIColor(red: 0.055, green: 0.065, blue: 0.09, alpha: 1)],
                     CGPoint(x: 170, y: 88), CGPoint(x: 210, y: 120))

        // Front fender
        let fender = UIBezierPath()
        fender.move(to: CGPoint(x: 34, y: 146))
        fender.addCurve(to: CGPoint(x: 110, y: 148), controlPoint1: CGPoint(x: 52, y: 122), controlPoint2: CGPoint(x: 92, y: 124))
        fender.addCurve(to: CGPoint(x: 100, y: 158), controlPoint1: CGPoint(x: 108, y: 152), controlPoint2: CGPoint(x: 104, y: 156))
        fender.addCurve(to: CGPoint(x: 42, y: 154), controlPoint1: CGPoint(x: 82, y: 140), controlPoint2: CGPoint(x: 58, y: 140))
        fender.close()
        gradientFill(fender, [UIColor(red: 0.28, green: 0.33, blue: 0.43, alpha: 1), UIColor(red: 0.09, green: 0.11, blue: 0.16, alpha: 1)],
                     CGPoint(x: 40, y: 132), CGPoint(x: 90, y: 160))

        // Windshield
        let windshield = UIBezierPath()
        windshield.move(to: CGPoint(x: 76, y: 74))
        windshield.addCurve(to: CGPoint(x: 96, y: 30), controlPoint1: CGPoint(x: 80, y: 54), controlPoint2: CGPoint(x: 86, y: 38))
        windshield.addCurve(to: CGPoint(x: 114, y: 34), controlPoint1: CGPoint(x: 102, y: 26), controlPoint2: CGPoint(x: 110, y: 28))
        windshield.addCurve(to: CGPoint(x: 112, y: 84), controlPoint1: CGPoint(x: 118, y: 50), controlPoint2: CGPoint(x: 118, y: 70))
        windshield.addCurve(to: CGPoint(x: 76, y: 74), controlPoint1: CGPoint(x: 98, y: 84), controlPoint2: CGPoint(x: 86, y: 80))
        windshield.close()
        UIColor(white: 1.0, alpha: traitCollection.userInterfaceStyle == .dark ? 0.22 : 0.55).setFill()
        windshield.fill()
        UIColor(white: 1.0, alpha: 0.42).setStroke()
        windshield.lineWidth = 1.5
        windshield.stroke()

        // Handlebar and mirror
        let handlebar = UIBezierPath()
        handlebar.move(to: CGPoint(x: 106, y: 70))
        handlebar.addLine(to: CGPoint(x: 142, y: 64))
        UIColor(red: 0.12, green: 0.15, blue: 0.22, alpha: 1).setStroke()
        handlebar.lineWidth = 5
        handlebar.lineCapStyle = .round
        handlebar.stroke()

        let mirrorStem = UIBezierPath()
        mirrorStem.move(to: CGPoint(x: 132, y: 64))
        mirrorStem.addLine(to: CGPoint(x: 146, y: 44))
        UIColor(red: 0.36, green: 0.42, blue: 0.54, alpha: 1).setStroke()
        mirrorStem.lineWidth = 3
        mirrorStem.lineCapStyle = .round
        mirrorStem.stroke()
        let mirror = UIBezierPath(ovalIn: CGRect(x: 138, y: 34, width: 22, height: 12))
        UIColor(red: 0.30, green: 0.36, blue: 0.48, alpha: 1).setFill()
        mirror.fill()

        // Headlight
        let headlight = UIBezierPath(ovalIn: CGRect(x: 46, y: 96, width: 22, height: 12))
        UIColor(red: 0.72, green: 0.88, blue: 1.00, alpha: 0.95).setFill()
        headlight.fill()
        let headlightGlow = UIBezierPath(ovalIn: CGRect(x: 40, y: 90, width: 34, height: 24))
        UIColor(red: 0.45, green: 0.70, blue: 1.00, alpha: 0.20).setFill()
        headlightGlow.fill()

        // Accent line along the floorboard
        let accent = UIBezierPath()
        accent.move(to: CGPoint(x: 120, y: 152))
        accent.addLine(to: CGPoint(x: 184, y: 156))
        HomePalette.accent.resolvedColor(with: traitCollection).withAlphaComponent(0.85).setStroke()
        accent.lineWidth = 2.5
        accent.lineCapStyle = .round
        accent.stroke()
    }
}

/// A left-aligned Wi-Fi preset row with a checkmark, title and detail line.
final class DashboardPresetRow: UIControl {
    private let checkView = UIImageView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let isChosen: Bool

    init(title: String, subtitle: String, selected: Bool) {
        self.isChosen = selected
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        layer.cornerRadius = 14
        layer.cornerCurve = .continuous
        backgroundColor = selected ? HomePalette.pillBackground : .clear

        checkView.image = UIImage(systemName: selected ? "checkmark.circle.fill" : "circle",
                                  withConfiguration: UIImage.SymbolConfiguration(pointSize: 20, weight: .medium))
        checkView.contentMode = .scaleAspectFit
        checkView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 15, weight: .semibold)
        titleLabel.textAlignment = .left
        titleLabel.lineBreakMode = .byTruncatingTail
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.text = subtitle
        subtitleLabel.font = .systemFont(ofSize: 12, weight: .regular)
        subtitleLabel.textAlignment = .left
        subtitleLabel.textColor = HomePalette.secondaryText
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false

        let textStack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        textStack.axis = .vertical
        textStack.alignment = .leading
        textStack.spacing = 2
        textStack.isUserInteractionEnabled = false
        textStack.translatesAutoresizingMaskIntoConstraints = false

        let stack = UIStackView(arrangedSubviews: [checkView, textStack])
        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 12
        stack.isUserInteractionEnabled = false
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        NSLayoutConstraint.activate([
            heightAnchor.constraint(greaterThanOrEqualToConstant: 54),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 7),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -7),
            checkView.widthAnchor.constraint(equalToConstant: 22),
            checkView.heightAnchor.constraint(equalToConstant: 22)
        ])
        isAccessibilityElement = true
        accessibilityLabel = "\(title)，\(subtitle)"
        accessibilityTraits = .button
        if selected { accessibilityTraits.insert(.selected) }
        refreshColors()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    override var isHighlighted: Bool {
        didSet { alpha = isHighlighted ? 0.65 : 1 }
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        refreshColors()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        refreshColors()
    }

    private func refreshColors() {
        checkView.tintColor = isChosen ? HomePalette.accent : HomePalette.secondaryText
        titleLabel.textColor = isChosen ? HomePalette.accent : HomePalette.primaryText
        subtitleLabel.textColor = HomePalette.secondaryText
        backgroundColor = isChosen ? HomePalette.pillBackground : .clear
    }
}

/// A tappable summary row inside a dashboard card (title + current value + chevron).
final class DashboardInfoRow: UIControl {
    let valueLabel = UILabel()
    private let titleLabel = UILabel()
    private let iconView = UIImageView()
    private let chevron = UIImageView(image: UIImage(systemName: "chevron.right",
        withConfiguration: UIImage.SymbolConfiguration(pointSize: 12, weight: .semibold)))

    init(title: String, symbol: String) {
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        iconView.image = UIImage(systemName: symbol, withConfiguration: UIImage.SymbolConfiguration(pointSize: 15, weight: .semibold))
        iconView.contentMode = .scaleAspectFit
        iconView.tintColor = HomePalette.accent
        iconView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 15, weight: .medium)
        titleLabel.textColor = HomePalette.secondaryText
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        valueLabel.font = .systemFont(ofSize: 15, weight: .semibold)
        valueLabel.textColor = HomePalette.primaryText
        valueLabel.textAlignment = .right
        valueLabel.numberOfLines = 1
        valueLabel.adjustsFontSizeToFitWidth = true
        valueLabel.minimumScaleFactor = 0.75
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        chevron.contentMode = .scaleAspectFit
        chevron.tintColor = HomePalette.tertiaryText
        chevron.translatesAutoresizingMaskIntoConstraints = false

        let stack = UIStackView(arrangedSubviews: [iconView, titleLabel, valueLabel, chevron])
        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 10
        stack.isUserInteractionEnabled = false
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        NSLayoutConstraint.activate([
            heightAnchor.constraint(greaterThanOrEqualToConstant: 44),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor),
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 4),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -4),
            iconView.widthAnchor.constraint(equalToConstant: 20),
            iconView.heightAnchor.constraint(equalToConstant: 20),
            chevron.widthAnchor.constraint(equalToConstant: 10)
        ])
        titleLabel.setContentHuggingPriority(.required, for: .horizontal)
        titleLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        valueLabel.setContentHuggingPriority(.defaultLow, for: .horizontal)
        accessibilityTraits = .button
        isAccessibilityElement = true
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    override func layoutSubviews() {
        super.layoutSubviews()
        let parts = [titleLabel.text, valueLabel.text].compactMap { $0 }.filter { !$0.isEmpty }
        accessibilityLabel = parts.joined(separator: "，")
    }

    override var isHighlighted: Bool {
        didSet { alpha = isHighlighted ? 0.65 : 1 }
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        refreshColors()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        refreshColors()
    }

    private func refreshColors() {
        titleLabel.textColor = HomePalette.secondaryText
        valueLabel.textColor = HomePalette.primaryText
        iconView.tintColor = HomePalette.accent
        chevron.tintColor = HomePalette.tertiaryText
    }
}
