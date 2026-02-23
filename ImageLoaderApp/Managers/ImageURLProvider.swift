//
//  ImageURLProvider.swift
//  ImageLoaderApp
//
//  Created by Олег Федоров on 26.10.2025.
//

import Foundation

protocol ImageURLProviderProtocol {
    func getImageURLs() -> [URL]
    func getSimpleImageURLs() -> [URL]
}

final class ImageURLProvider: ImageURLProviderProtocol {
    func getImageURLs() -> [URL] {
        let urlStrings = [
            "https://loremflickr.com/800/600/dog?lock=1",
            "https://loremflickr.com/800/600/cat?lock=2",
            "https://loremflickr.com/800/600/nature?lock=3",
            "https://loremflickr.com/1200/800/city?lock=4",
            "https://loremflickr.com/1200/800/beach?lock=5",
            "https://loremflickr.com/1200/800/mountain?lock=6",
            "https://loremflickr.com/800/600/cat?lock=7",
            "https://loremflickr.com/800/600/nature?lock=8",
            "https://loremflickr.com/1200/800/city?lock=9",
            "https://loremflickr.com/1200/800/beach?lock=10",
            "https://loremflickr.com/1200/800/mountain?lock=11",
            "https://loremflickr.com/800/600/cat?lock=12",
            "https://loremflickr.com/800/600/nature?lock=13",
            "https://loremflickr.com/1200/800/city?lock=14",
            "https://loremflickr.com/1200/800/beach?lock=15",
            "https://loremflickr.com/1200/800/mountain?lock=16",
            "https://loremflickr.com/800/600/cat?lock=17",
            "https://loremflickr.com/800/600/nature?lock=18",
            "https://loremflickr.com/1200/800/city?lock=19",
            "https://loremflickr.com/1200/800/beach?lock=20",
            "https://loremflickr.com/1200/800/mountain?lock=21",
            "https://loremflickr.com/800/600/cat?lock=22",
            "https://loremflickr.com/800/600/nature?lock=23",
            "https://loremflickr.com/1200/800/city?lock=24",
            "https://loremflickr.com/1200/800/beach?lock=25",
            "https://loremflickr.com/1200/800/mountain?lock=26",
            "https://loremflickr.com/800/600/cat?lock=27",
            "https://loremflickr.com/800/600/nature?lock=28",
            "https://loremflickr.com/1200/800/city?lock=29",
            "https://loremflickr.com/1200/800/beach?lock=30",
            "https://loremflickr.com/1200/800/mountain?lock=31",
            "https://loremflickr.com/800/600/cat?lock=32",
            "https://loremflickr.com/800/600/nature?lock=33",
            "https://loremflickr.com/1200/800/city?lock=34",
            "https://loremflickr.com/1200/800/beach?lock=35",
            "https://loremflickr.com/1200/800/mountain?lock=36",
            "https://loremflickr.com/800/600/cat?lock=42",
            "https://loremflickr.com/800/600/nature?lock=43",
            "https://loremflickr.com/1200/800/city?lock=44",
            "https://loremflickr.com/1200/800/beach?lock=45",
            "https://loremflickr.com/1200/800/mountain?lock=46",
            "https://loremflickr.com/800/600/cat?lock=52",
            "https://loremflickr.com/800/600/nature?lock=53",
            "https://loremflickr.com/1200/800/city?lock=54",
            "https://loremflickr.com/1200/800/beach?lock=55",
            "https://loremflickr.com/1200/800/mountain?lock=56"
        ]
        
        let urls = urlStrings.compactMap { URL(string: $0) }
        
        if urls.count != urlStrings.count {
            print("⚠️ Some image URLs are invalid")
        }
        
        return urls
    }
    
    func getSimpleImageURLs() -> [URL] {
        let urlStrings = [
            "https://placehold.co/1980x1120/1E90FF/FFFFFF/png?text=Ocean+Blue",
            "https://placehold.co/1980x1120/FF8C00/FFFFFF/png?text=Sunset+Orange",
            "https://placehold.co/1980x1120/32CD32/FFFFFF/png?text=Fresh+Green",
            "https://placehold.co/1980x1120/8A2BE2/FFFFFF/png?text=Purple+Vibe",
            "https://placehold.co/1980x1120/DC143C/FFFFFF/png?text=Crimson+Red",
            "https://placehold.co/1980x1120/2F4F4F/FFFFFF/png?text=Dark+Slate"
        ]
        
        let urls = urlStrings.compactMap { URL(string: $0) }
        
        if urls.count != urlStrings.count {
            print("⚠️ Some image URLs are invalid")
        }
        
        return urls
    }
}
