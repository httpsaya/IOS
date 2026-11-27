import Foundation

struct Hero: Codable {
    let id: Int
    let name: String
    let appearance: Appearance
    let biography: Biography
    let powerstats: Powerstats
    let images: HeroImages
}

struct Appearance: Codable {
    let gender: String?
    let race: String?
    let height: [String]?
    let eyeColor: String?
    let hairColor: String?
}

struct Biography: Codable {
    let fullName: String?
    let publisher: String?
    let alignment: String?
    let placeOfBirth: String?
}

struct Powerstats: Codable {
    let intelligence: Int?
    let strength: Int?
    let speed: Int?
    let durability: Int?
    let power: Int?
    let combat: Int?
}

struct HeroImages: Codable {
    let xs: URL?
    let md: URL?
    let lg: URL?
}

extension Optional where Wrapped == String {
    var readable: String {
        guard let text = self?.trimmingCharacters(in: .whitespacesAndNewlines),
              !text.isEmpty, text != "-", text != "0 cm", text.lowercased() != "null"
        else { return "Unknown" }
        return text
    }
}
