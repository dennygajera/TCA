import Foundation
import ComposableArchitecture

enum RemoteTaskAPI {
    static func fetch() async throws -> [RemoteTask] {
        
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/todos?userId=1") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.timeoutInterval = 10
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        print("all good")
        return try JSONDecoder().decode([RemoteTask].self, from: data)
    }
}
