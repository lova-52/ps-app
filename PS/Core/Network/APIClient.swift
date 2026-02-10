import Foundation

final class APIClient {

    static let shared = APIClient()

    func get<T: Decodable>(
        _ endpoint: String,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        guard let url = URL(string: API.baseURL + endpoint) else {
            print("âŒ URL invalid")
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        if let token = TokenStorage.shared.get() {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
            print("đŸ” JWT attached")
        } else {
            print("â ï¸ No JWT")
        }

        print("â¡ï¸ REQUEST:", request.url?.absoluteString ?? "")

        URLSession.shared.dataTask(with: request) { data, response, error in

            if let error = error {
                print("âŒ Network error:", error)
                completion(.failure(error))
                return
            }

            if let http = response as? HTTPURLResponse {
                print("đŸ“¡ Status code:", http.statusCode)
            }

            guard let data = data else {
                print("âŒ No data returned")
                completion(.failure(NSError(domain: "NoData", code: -1)))
                return
            }

            print("đŸ“¦ Raw response:", String(data: data, encoding: .utf8) ?? "")

            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decoded))
            } catch {
                print("âŒ Decode error:", error)
                completion(.failure(error))
            }

        }.resume()
    }
}
