//
//  RMAPIService.swift
//  RickAndMortyApp
//
//  Created by Oscar Brito on 6/14/26.
//

import Foundation

class RMAPIService {

    private let baseUrlString: String = "https://rickandmortyapi.com/api/character"

    func fetchCharacters(page: Int, name: String?) async throws -> CharacterResponse {

        guard var components: URLComponents = URLComponents(string: baseUrlString) else {
            throw RMAPIError.invalidUrl
        }

        var queryItems: [URLQueryItem] = []

        queryItems.append(URLQueryItem(name: "page", value: String(page)))

        if let nameValue: String = name {
            if nameValue.isEmpty == false {
                queryItems.append(URLQueryItem(name: "name", value: nameValue))
            }
        }

        components.queryItems = queryItems

        guard let url: URL = components.url else {
            throw RMAPIError.invalidUrl
        }

        let dataAndResponse: (Data, URLResponse) = try await URLSession.shared.data(from: url)
        let data: Data = dataAndResponse.0
        let response: URLResponse = dataAndResponse.1

        guard let httpResponse: HTTPURLResponse = response as? HTTPURLResponse else {
            throw RMAPIError.invalidResponse
        }

        let statusCode: Int = httpResponse.statusCode

        if statusCode == 200 {
        } else if statusCode == 404 {
            throw RMAPIError.noResults
        } else {
            throw RMAPIError.badStatusCode
        }

        let decoder: JSONDecoder = JSONDecoder()

        do {
            let decodedResponse: CharacterResponse = try decoder.decode(CharacterResponse.self, from: data)
            return decodedResponse
        } catch {
            throw RMAPIError.decodingFailed
        }
    }
}
