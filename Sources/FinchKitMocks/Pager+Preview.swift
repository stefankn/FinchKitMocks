//
//  Pager+Preview.swift
//  FinchKitMocks
//
//  Created by Stefan Klein Nulent on 09/02/2025.
//

import Foundation
import FinchKit

extension Pager where Element == Album, Filter == AlbumFilter {
    
    // MARK: - Functions
    
    public static func preview(_ count: Int) -> Pager<Album, AlbumFilter> {
        Pager(items: Album.preview(count), total: count, limit: count, page: 1, filter: nil, sorting: .added)
    }
}

extension Pager where Element == Item, Filter == SingletonFilter {
    
    // MARK: - Functions
    
    public static func preview(_ count: Int) -> Pager<Item, SingletonFilter> {
        Pager(items: Item.preview(count), total: count, limit: count, page: 1, filter: nil, sorting: .added)
    }
}
