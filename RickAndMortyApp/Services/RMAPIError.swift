//
//  RMAPIError.swift
//  RickAndMortyApp
//
//  Created by Oscar Brito on 6/14/26.
//

import Foundation

enum RMAPIError: Error {
    case invalidUrl
    case requestFailed
    case invalidResponse
    case badStatusCode
    case noResults
    case decodingFailed
}
