import UIKit

struct DashboardVehicleProfile: Equatable {
    var brand: String
    var model: String
    var color: String
    var year: String
}

/// User-editable display information for the dashboard vehicle card. It is purely
/// presentation data; the actual CarPlay/vehicle protocol settings remain unchanged.
enum VehicleProfileStore {
    private static let brandKey = "dashboardVehicleBrand"
    private static let modelKey = "dashboardVehicleModel"
    private static let colorKey = "dashboardVehicleColor"
    private static let yearKey = "dashboardVehicleYear"
    private static let imageKey = "dashboardVehicleImagePNG"

    static func profile(defaults: DashboardVehicleProfile) -> DashboardVehicleProfile {
        let store = UserDefaults.standard
        return DashboardVehicleProfile(
            brand: store.string(forKey: brandKey) ?? defaults.brand,
            model: store.string(forKey: modelKey) ?? defaults.model,
            color: store.string(forKey: colorKey) ?? defaults.color,
            year: store.string(forKey: yearKey) ?? defaults.year
        )
    }

    static func save(_ profile: DashboardVehicleProfile) {
        let store = UserDefaults.standard
        store.set(profile.brand, forKey: brandKey)
        store.set(profile.model, forKey: modelKey)
        store.set(profile.color, forKey: colorKey)
        store.set(profile.year, forKey: yearKey)
    }

    static func reset() {
        let store = UserDefaults.standard
        [brandKey, modelKey, colorKey, yearKey].forEach { store.removeObject(forKey: $0) }
    }

    static func isCustomized() -> Bool {
        let store = UserDefaults.standard
        return [brandKey, modelKey, colorKey, yearKey].contains { store.string(forKey: $0) != nil }
    }

    /// Optional custom image selected by the user.
    static var customImage: UIImage? {
        guard let data = UserDefaults.standard.data(forKey: imageKey) else { return nil }
        return UIImage(data: data)
    }

    static func saveCustomImage(_ image: UIImage?) {
        guard let image else {
            UserDefaults.standard.removeObject(forKey: imageKey)
            return
        }
        let side: CGFloat = 900
        let scale = max(side / image.size.width, side / image.size.height)
        let size = CGSize(width: image.size.width * scale, height: image.size.height * scale)
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        let png = UIGraphicsImageRenderer(size: CGSize(width: 900, height: 900), format: format).pngData { _ in
            image.draw(in: CGRect(x: (900 - size.width) / 2, y: (900 - size.height) / 2, width: size.width, height: size.height))
        }
        UserDefaults.standard.set(png, forKey: imageKey)
    }

    static func clearCustomImage() {
        UserDefaults.standard.removeObject(forKey: imageKey)
    }

    /// Bundled official vehicle image (drop `vehicle-hero.png` / `.jpg` into App/Support),
    /// then a user-selected image, otherwise nil so the view draws its built-in scooter.
    static var heroImage: UIImage? {
        for ext in ["png", "jpg", "jpeg"] {
            if let url = Bundle.main.url(forResource: "vehicle-hero", withExtension: ext),
               let data = try? Data(contentsOf: url), let image = UIImage(data: data) {
                return image
            }
        }
        if let image = UIImage(named: "vehicle-hero") { return image }
        return customImage
    }
}
