//
//  User.swift
//  TalySdk-Demo
//
//  Created by Mehul Goswami on 06/09/23.
//

import Foundation
import Security

class User {
    private static let userDefaults = UserDefaults.standard

    /// The example screen does not keep what the user types. This removes
    /// copies left by older demo builds in UserDefaults and the Keychain.
    static func deleteStoredCredentials() {
        userDefaults.removeObject(forKey: "password")
        userDefaults.removeObject(forKey: "userName")
        userDefaults.removeObject(forKey: "clientId")
        userDefaults.removeObject(forKey: "clientSecret")
        userDefaults.removeObject(forKey: "merchantKey")
        userDefaults.removeObject(forKey: "merchantSecret")

        for account in [
            "checkoutAccessToken",
            "merchantPassword",
            "password",
            "userName",
            "merchantKey",
            "merchantSecret",
            "clientId",
            "clientSecret"
        ] {
            KeychainSecret.delete(account: account)
        }
    }
}

private enum KeychainSecret {
    private static let service = "com.Taly.sdkTest"

    private static func query(account: String) -> [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
    }

    static func delete(account: String) {
        SecItemDelete(query(account: account) as CFDictionary)
    }
}
