
import Foundation

struct ProductResponse: Codable {
    let products: [Products]
}

struct Products: Codable {
    var id: Int
    var title: String
    var category: String
    var description: String
    let price: Double
    let thumbnail: String
}
