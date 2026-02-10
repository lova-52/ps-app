//
//  TokenStorage.swift
//  PS
//
//  Created by Apple on 10/2/26.
//
import Foundation

final class TokenStorage {
    static let shared = TokenStorage()
    private let key = "ps_jwt"
    
    func save(_ token: String) {
        UserDefaults.standard.set(token, forKey: key)
    }
    
    func get() -> String? {
        UserDefaults.standard.string(forKey: key)
    }
    
    func clear() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}
