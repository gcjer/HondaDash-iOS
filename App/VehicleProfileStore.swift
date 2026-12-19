import UIKit

struct DashboardVehicleProfile: Equatable {
    var brand: String
    var model: String
    var color: String
    var year: String
}

struct DashboardCatalogSelection: Equatable {
    let brandId: String
    let brandName: String
    let modelId: String
    let modelName: String
    let colorName: String
    let imagePath: String
}

/// User-editable display information for the dashboard vehicle card. It is purely
/// presentation data; the actual CarPlay/vehicle protocol settings remain unchanged.
enum VehicleProfileStore {
    private static let brandKey = "dashboardVehicleBrand"
    private static let modelKey = "dashboardVehicleModel"
    private static let colorKey = "dashboardVehicleColor"
    private static let yearKey = "dashboardVehicleYear"
    private static let imageKey = "dashboardVehicleImagePNG"
    private static let catalogBrandIdKey = "dashboardCatalogBrandId"
    private static let catalogBrandNameKey = "dashboardCatalogBrandName"
    private static let catalogModelIdKey = "dashboardCatalogModelId"
    private static let catalogModelNameKey = "dashboardCatalogModelName"
    private static let catalogColorNameKey = "dashboardCatalogColorName"
    private static let catalogImagePathKey = "dashboardCatalogImagePath"

    private static let defaultLogo: UIImage? = {
        for name in ["honda-logo-hero", "honda-logo"] {
            for ext in ["png", "jpg", "jpeg"] {
                if let url = Bundle.main.url(forResource: name, withExtension: ext),
                   let data = try? Data(contentsOf: url), let image = UIImage(data: data) {
                    return image
                }
            }
            if let image = UIImage(named: name) { return image }
        }
        return nil
    }()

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
        [brandKey, modelKey, colorKey, yearKey, imageKey,
         catalogBrandIdKey, catalogBrandNameKey, catalogModelIdKey, catalogModelNameKey,
         catalogColorNameKey, catalogImagePathKey]
            .forEach { store.removeObject(forKey: $0) }
    }

    static func isCustomized() -> Bool {
        let store = UserDefaults.standard
        return [brandKey, modelKey, colorKey, yearKey].contains { store.string(forKey: $0) != nil }
    }

    static var customImage: UIImage? {
        guard let data = UserDefaults.standard.data(forKey: imageKey) else { return nil }
        return UIImage(data: data)
    }

    static func saveCustomImage(_ image: UIImage?) {
        guard let image else {
            UserDefaults.standard.removeObject(forKey: imageKey)
            return
        }
        let maxSide: CGFloat = 1000
        let scale = min(1, maxSide / max(image.size.width, image.size.height))
        let target = CGSize(width: max(1, image.size.width * scale), height: max(1, image.size.height * scale))
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let png = UIGraphicsImageRenderer(size: target, format: format).pngData { _ in
            image.draw(in: CGRect(origin: .zero, size: target))
        }
        UserDefaults.standard.set(png, forKey: imageKey)
        clearCatalogSelection()
    }

    static func clearCustomImage() {
        UserDefaults.standard.removeObject(forKey: imageKey)
    }

    static var catalogSelection: DashboardCatalogSelection? {
        let store = UserDefaults.standard
        guard let brandId = store.string(forKey: catalogBrandIdKey),
              let modelId = store.string(forKey: catalogModelIdKey),
              let imagePath = store.string(forKey: catalogImagePathKey) else { return nil }
        return DashboardCatalogSelection(
            brandId: brandId,
            brandName: store.string(forKey: catalogBrandNameKey) ?? "",
            modelId: modelId,
            modelName: store.string(forKey: catalogModelNameKey) ?? "",
            colorName: store.string(forKey: catalogColorNameKey) ?? "",
            imagePath: imagePath
        )
    }

    static func saveCatalogSelection(brand: VehicleCatalogBrand, model: VehicleCatalogModel, color: VehicleCatalogColor) {
        let store = UserDefaults.standard
        store.set(brand.id, forKey: catalogBrandIdKey)
        store.set(brand.name, forKey: catalogBrandNameKey)
        store.set(model.id, forKey: catalogModelIdKey)
        store.set(model.name, forKey: catalogModelNameKey)
        store.set(color.name, forKey: catalogColorNameKey)
        store.set(color.image, forKey: catalogImagePathKey)
        store.removeObject(forKey: imageKey)
        var profile = self.profile(defaults: DashboardVehicleProfile(brand: brand.name, model: model.name, color: "星夜黑", year: "2026"))
        profile.brand = brand.name
        profile.model = model.name
        if !color.name.isEmpty { profile.color = color.name }
        if let year = yearFrom(name: model.name) { profile.year = year }
        save(profile)
    }

    static func clearCatalogSelection() {
        let store = UserDefaults.standard
        [catalogBrandIdKey, catalogBrandNameKey, catalogModelIdKey, catalogModelNameKey,
         catalogColorNameKey, catalogImagePathKey]
            .forEach { store.removeObject(forKey: $0) }
    }

    static func resetImageToDefault() {
        clearCustomImage()
        clearCatalogSelection()
    }

    static var imageSourceDescription: String {
        if let selection = catalogSelection {
            let brand = selection.brandName.isEmpty ? "" : selection.brandName + " "
            let color = selection.colorName.isEmpty ? "" : " · " + selection.colorName
            return CWL("官方车型库 · {1}", [brand + selection.modelName + color])
        }
        if customImage != nil { return CWL("相册自定义图片") }
        return CWL("默认 Honda 标志")
    }

    /// Priority: selected official catalog image (cached locally) → user photo → bundled Honda logo.
    static var heroImage: UIImage? {
        if let selection = catalogSelection,
           let image = VehicleCatalogService.cachedImage(relativePath: selection.imagePath) {
            return image
        }
        if let custom = customImage { return custom }
        return defaultLogo
    }

    private static func yearFrom(name: String) -> String? {
        let patterns = ["2026", "2025", "2024", "2023"]
        return patterns.first { name.contains($0) }
    }
}
