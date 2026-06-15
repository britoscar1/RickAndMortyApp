//
//  Secrets.swift
//  RickAndMortyApp
//
//  Created by Oscar Brito on 6/14/26.
//

import Foundation

enum Secrets {
    static var RMAPIKey: String {
        guard let key = Bundle.main.infoDictionary?["RM_API_KEY"] as? String else {
            fatalError("Couldnt read API key")
        }
        return key
    }
}
