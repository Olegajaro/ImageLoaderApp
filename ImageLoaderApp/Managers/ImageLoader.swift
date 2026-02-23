//
//  ImageLoader.swift
//  ImageLoaderApp
//
//  Created by Олег Федоров on 26.10.2025.
//

import UIKit

protocol ImageLoaderProtocol: AnyObject {
    func loadImage(from url: URL,
                   completion: @escaping (Result<UIImage, ImageDownloadError>) -> Void)
    func cancelLoad(for url: URL)
    func clearAllCaches()
    
    func totalStorage() -> Double
}

final class ImageLoader: ImageLoaderProtocol {
    private let memoryCache: MemoryCacheProtocol
    private let diskCache: DiskCacheProtocol
    private let downloader: ImageDownloaderProtocol
    private let userDefaultsCache: UserDefaultsCacheProtocol
    
    init(memoryCache: MemoryCacheProtocol = MemoryCache(),
         diskCache: DiskCacheProtocol = DiskCache(),
         downloader: ImageDownloaderProtocol = ImageDownloader(),
         userDefaultsCache: UserDefaultsCacheProtocol = UserDefaultsCache()
    ) {
        self.memoryCache = memoryCache
        self.diskCache = diskCache
        self.downloader = downloader
        self.userDefaultsCache = userDefaultsCache
    }
    
    func loadImage(from url: URL,
                   completion: @escaping (Result<UIImage, ImageDownloadError>) -> Void) {
        if let memoryImage = memoryCache.image(forKey: url.absoluteString) {
            print("DEBUG: from memory")
            completion(.success(memoryImage))
        } else if let diskImage = diskCache.load(for: url) {
            memoryCache.insert(diskImage, forKey: url.absoluteString)
            print("DEBUG: from disk")
            completion(.success(diskImage))
        } else if let userDefaultsImage = userDefaultsCache.loadImage(for: url) {
            print("DEBUG: from user defaults")
            completion(.success(userDefaultsImage))
        } else {
            downloader.download(from: url) { [weak self] result in
                guard let self else { return }
                switch result {
                case .success(let image):
//                    memoryCache.insert(image, forKey: url.absoluteString)
//                    diskCache.save(image, for: url)
                    userDefaultsCache.saveImage(image, for: url)
                    
                case .failure(let failure):
                    print("DEBUG: download image error - \(failure.errorDescription ?? "unknown error")")
                }
                print("DEBUG: from network")
                completion(result)
            }
        }
    }
    
    func cancelLoad(for url: URL) {
        downloader.cancel(for: url)
    }
    
    func clearAllCaches() {
//        memoryCache.removeAllObjects()
//        diskCache.deleteCache()
        userDefaultsCache.removeAllStoredImages()
        print("user defaults keys - \(UserDefaults.standard.dictionaryRepresentation().keys)")
        print("size user defaults - \(totalStorage())")
    }
    
    func totalStorage() -> Double {
        userDefaultsCache.totalStoredImagesSizeInMB()
    }
}
