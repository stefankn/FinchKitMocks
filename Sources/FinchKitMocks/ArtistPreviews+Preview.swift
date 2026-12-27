//
//  ArtistPreviews+Preview.swift
//  FinchKitMocks
//
//  Created by Stefan Klein Nulent on 27/12/2026.
//

import Foundation
import FinchKit

public extension ArtistPreviews {
    
    // MARK: - Properties
    
    /// Five songs, found by name. The links don't play.
    static var preview: ArtistPreviews {
        .init(
            artist: "Similar artist",
            url: URL(string: "https://www.deezer.com/artist/644"),
            matchedBy: .name,
            expiresAt: Date.now.addingTimeInterval(15 * 60),
            tracks: (1...5).map { index in
                TrackPreview(
                    title: "Popular song \(index)",
                    duration: .seconds(180 + index * 17),
                    previewURL: URL(string: "https://example.com/preview\(index).mp3")!
                )
            }
        )
    }
}
