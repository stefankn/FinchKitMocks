//
//  SimilarArtist+Preview.swift
//  FinchKitMocks
//
//  Created by Stefan Klein Nulent on 27/12/2026.
//

import Foundation
import FinchKit

public extension SimilarArtist {
    
    // MARK: - Properties
    
    static var preview: SimilarArtist {
        .preview(id: 1)
    }
    
    
    
    // MARK: - Functions
    
    /// Every third one is in the library, and every fifth one has no MusicBrainz id.
    static func preview(id: Int) -> SimilarArtist {
        .init(
            name: "Similar artist \(id)",
            musicBrainzId: id % 5 == 0 ? nil : String(format: "00000000-0000-0000-0000-%012d", id),
            match: 1 - Double(id - 1) * 0.05,
            url: URL(string: "https://musicbrainz.org/artist/410c9baf-5469-44f6-9852-826524b80c61")!,
            discogsArtistId: id % 3 == 0 ? 1000 + id : nil
        )
    }
    
    static func preview(_ count: Int) -> [SimilarArtist] {
        (1...count).map {
            .preview(id: $0)
        }
    }
}
