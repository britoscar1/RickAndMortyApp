//
//  CharacterNotesStore.swift
//  RickAndMortyApp
//
//  Created by Oscar Brito on 6/14/26.
//

import Foundation

class CharacterNotesStore {

    private let userDefaults: UserDefaults = UserDefaults.standard

    private func makeKey(characterId: Int) -> String {
        return "character_note_\(characterId)"
    }

    func loadNote(characterId: Int) -> String {
        let key: String = makeKey(characterId: characterId)
        let savedNote: String? = userDefaults.string(forKey: key)

        if let note: String = savedNote {
            return note
        } else {
            return ""
        }
    }

    func saveNote(characterId: Int, note: String) {
        let key: String = makeKey(characterId: characterId)
        userDefaults.set(note, forKey: key)
    }

    func clearNote(characterId: Int) {
        let key: String = makeKey(characterId: characterId)
        userDefaults.removeObject(forKey: key)
    }
}
