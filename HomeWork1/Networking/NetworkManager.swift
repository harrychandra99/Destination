//
//  NetoworkManager.swift
//  HomeWork1
//
//  Created by Kalvin on 30/06/26.
//

import Foundation

struct NetworkManager {
    
    //mending singleton apa static func fetch data aja soalnya singletonnya aja ga dipke disini distruct ini ga ada parameter buat diinit singleton
    static let shared = NetworkManager()
    
    private init() {}
    
    func fetchData<T: Decodable>(from urlString: String) async throws -> T {
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        let decodedData = try JSONDecoder().decode(T.self, from: data)
        return decodedData
    }
}
