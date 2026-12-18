//
//  Album+Preview.swift
//  FinchKitMocks
//
//  Created by Stefan Klein Nulent on 07/02/2025.
//

import Foundation
import FinchKit

public extension Album {
    
    // MARK: - Properties
    
    static var preview: Album {
        .init(id: 1,
              title: "Sample album",
              artist: "Sample artist",
              filter: .album,
              type: "album",
              genre: "House",
              style: "Electronic",
              year: 2000,
              discCount: 1,
              label: "Acme Records",
              isArtworkAvailable: false,
              artworkPath: nil,
              addedAt: .distantPast,
              media: "CD",
              catalogNumber: "ABC",
              barcode: "123",
              asin: "123",
              discogsAlbumId: 123,
              discogsArtistId: 123,
              discogsLabelId: 123,
              isOfflineAvailable: false
        )
    }
    
    
    
    // MARK: - Functions
    
    static func preview(id: Int) -> Album {
        .init(id: id,
              title: "Sample album \(id)",
              artist: "Sample artist",
              filter: .album,
              type: "album",
              genre: "House",
              style: "Electronic",
              year: 2000,
              discCount: 1,
              label: "Acme Records",
              isArtworkAvailable: false,
              artworkPath: nil,
              addedAt: .distantPast,
              media: "CD",
              catalogNumber: "ABC",
              barcode: "123",
              asin: "123",
              discogsAlbumId: 123,
              discogsArtistId: 123,
              discogsLabelId: 123,
              isOfflineAvailable: false
        )
    }
    
    static func preview(_ count: Int) -> [Album] {
        (1...count).map {
            .preview(id: $0)
        }
    }
}
