//
//  UserDefaultsCache.swift
//  ImageLoaderApp
//
//  Created by Олег Федоров on 23.02.2026.
//

import CryptoKit
import UIKit

protocol UserDefaultsCacheProtocol {
    func saveImage(_ image: UIImage, for url: URL)
    func loadImage(for url: URL) -> UIImage?
    func removeAllStoredImages()
    func totalStoredImagesSizeInMB() -> Double
}

final class UserDefaultsCache: UserDefaultsCacheProtocol {
    private let ioQueue = DispatchQueue(
        label: "com.imageLoader.userDefaultsCacheQueue",
        qos: .utility
    )
    
    func saveImage(_ image: UIImage, for url: URL) {
        ioQueue.async { [weak self] in
            guard let self, let data = image.jpegData(compressionQuality: 1.0) else { return }
            
            let key = sha256(url.absoluteString)
            let defaults = UserDefaults.standard
            
            defaults.set(data, forKey: key)
            
            var storedKeys = defaults.stringArray(forKey: "storedImageKeys") ?? []
            if !storedKeys.contains(key) {
                storedKeys.append(key)
                defaults.set(storedKeys, forKey: "storedImageKeys")
            }
        }
    }
    
    func removeAllStoredImages() {
        let defaults = UserDefaults.standard
        
        guard let storedKeys = defaults.stringArray(forKey: "storedImageKeys") else {
            return
        }
        
        for key in storedKeys {
            defaults.removeObject(forKey: key)
        }
        
        defaults.removeObject(forKey: "storedImageKeys")
        
        defaults.synchronize()
        /*
         CFPrefsPlistSource<0x600002c0a280> (Domain: com.ofcompany.ImageLoaderApp, User: kCFPreferencesCurrentUser, ByHost: No, Container: (null), Contents Need Refresh: Yes): Attempting to store >= 4194304 bytes of data in CFPreferences/NSUserDefaults on this platform is invalid. This is a bug in ImageLoaderApp or a library it uses.
         <decode: bad range for [%@] got [offs:415 len:1137 within:0]>
         CFPrefsPlistSource<0x600002c0a280> (Domain: com.ofcompany.ImageLoaderApp, User: kCFPreferencesCurrentUser, ByHost: No, Container: (null), Contents Need Refresh: No): Transitioning into direct mode
         */
    }
    
//    func removeAllStoredImages() {
//        ioQueue.async {
//            let defaults = UserDefaults.standard
//            
//            guard let storedKeys = defaults.stringArray(forKey: "storedImageKeys") else {
//                return
//            }
//            
//            for key in storedKeys {
//                defaults.removeObject(forKey: key)
//            }
//            
//            defaults.removeObject(forKey: "storedImageKeys")
//        }
//    }
    
    func loadImage(for url: URL) -> UIImage? {
        let key = sha256(url.absoluteString)
        
        guard let data = UserDefaults.standard.data(forKey: key) else {
            return nil
        }
        return UIImage(data: data)
    }
    
    func totalStoredImagesSizeInMB() -> Double {
        let defaults = UserDefaults.standard
        
        guard let storedKeys = defaults.stringArray(forKey: "storedImageKeys") else {
            return 0
        }
        
        var totalBytes = 0
        
        for key in storedKeys {
            if let data = defaults.data(forKey: key) {
                totalBytes += data.count
            }
        }
        
        let totalMB = Double(totalBytes) / (1024.0 * 1024.0)
        return totalMB
    }
    
    private func sha256(_ string: String) -> String {
        let digest = SHA256.hash(data: Data(string.utf8))
        return digest.compactMap { String(format: "%02x", $0) }.joined()
    }
}
