import Foundation

struct MeResponse: Codable {
    let user: User
}

struct User: Codable {
    let id: Int
    let name: String
    let email: String
    let role: String?
    let roles: [String]?
}
