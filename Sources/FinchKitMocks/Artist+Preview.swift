//
//  Artist+Preview.swift
//  FinchKitMocks
//
//  Created by Stefan Klein Nulent on 27/12/2026.
//

import Foundation
import FinchKit

public extension Artist {
    
    // MARK: - Properties
    
    static var preview: Artist {
        .init(
            id: 123,
            name: "Sample artist",
            musicBrainzId: "410c9baf-5469-44f6-9852-826524b80c61",
            images: [
                .init(id: 1, kind: .background, source: .provider),
                .init(id: 2, kind: .image, source: .provider),
                .init(id: 3, kind: .thumbnail, source: .provider)
            ],
            primaryBackgroundId: nil,
            primaryImageId: nil,
            createdAt: .distantPast,
            updatedAt: .distantPast
        )
    }
    
    /// An artist the information provider has no images of.
    static var previewWithoutImages: Artist {
        .init(
            id: 124,
            name: "Sample artist without images",
            musicBrainzId: "",
            images: [],
            primaryBackgroundId: nil,
            primaryImageId: nil,
            createdAt: .distantPast,
            updatedAt: .distantPast
        )
    }
}
