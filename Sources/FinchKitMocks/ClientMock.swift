//
//  ClientMock.swift
//  FinchKitMocks
//
//  Created by Stefan Klein Nulent on 26/01/2025.
//

import Foundation
import FinchKit

public final actor ClientMock: Client {
    
    // MARK: - Properties
    
    // MARK: Client Properties
    
    public var url: URL? = nil
    
    
    
    // MARK: - Construction
    
    public init() {}
    
    
    
    // MARK: - Functions
    
    // MARK: Client Functions
    
    public func connect(to url: URL) async throws {

    }

    public func disconnect() {
        url = nil
    }
    
    public func getAlbums(filter: AlbumFilter, sorting: Sorting = .added, limit: Int, source: LibrarySource = .automatic) async throws -> Pager<Album, AlbumFilter> {
        Pager(items: Album.preview(10), total: 20, limit: limit, page: 1, filter: filter, sorting: .added)
    }
    
    public func getAlbum(for id: Int) async throws -> FinchKit.Album {
        .preview
    }
    
    public func getAlbums(artistId: Int, sorting: Sorting = .added, source: LibrarySource = .automatic) async throws -> [Album] {
        Album.preview(8)
    }
    
    public func getNextPage(_ pager: Pager<Album, AlbumFilter>) async throws -> Pager<Album, AlbumFilter> {
        Pager(items: Album.preview(10), total: 20, limit: pager.limit, page: pager.page, filter: pager.filter, sorting: pager.sorting)
    }
    
    public func getItems(for album: Album) async throws -> [Item] {
        Item.preview(20)
    }
    
    public func getEntries(for playlist: Playlist) async throws -> [PlaylistEntry] {
        PlaylistEntry.preview(20)
    }
    
    public func getSingletons(filter: SingletonFilter?, sorting: Sorting = .added, limit: Int, source: LibrarySource = .automatic) async throws -> Pager<Item, SingletonFilter> {
        Pager(items: Item.preview(20), total: 20, limit: 10, page: 1, filter: filter, sorting: .added)
    }
    
    public func getNextPage(_ pager: Pager<Item, SingletonFilter>) async throws -> Pager<Item, SingletonFilter> {
        Pager(items: Item.preview(20), total: 20, limit: 10, page: 1, filter: nil, sorting: .added)
    }
    
    public func getSingletons(artistId: Int, sorting: Sorting = .added, source: LibrarySource = .automatic) async throws -> [Item] {
        Item.preview(5)
    }
    
    public func getArtist(id: Int) async throws -> Artist? {
        .preview
    }
    
    public func artistBackgroundURL(for artist: Artist) -> URL? {
        artist.hasBackground ? getRandomArtwork() : nil
    }
    
    public func artistImageURL(for artist: Artist) -> URL? {
        artist.hasImage ? getRandomArtwork() : nil
    }
    
    public func artistThumbnailURL(for artist: Artist) -> URL? {
        artist.hasThumbnail ? getRandomArtwork() : nil
    }
    
    public func artistLogoURL(for artist: Artist) -> URL? {
        nil
    }
    
    public func getSimilarArtists(artistId: Int) async throws -> [SimilarArtist] {
        SimilarArtist.preview(12)
    }
    
    public func getPreviews(for artist: SimilarArtist) async throws -> ArtistPreviews? {
        artist.musicBrainzId == nil ? nil : .preview
    }
    
    public func similarArtistThumbnailURL(for artist: SimilarArtist) -> URL? {
        artist.musicBrainzId == nil ? nil : getRandomArtwork()
    }
    
    public func path(for album: Album) async throws -> String {
        ""
    }
    
    public func delete(_ album: Album, deleteFiles: Bool) async throws {
        
    }
    
    public func artworkURL(for album: Album) -> URL? {
        getRandomArtwork()
    }
    
    public func artworkThumbnailURL(for album: Album) -> URL? {
        getRandomArtwork()
    }
    
    public func getStats() async throws -> Stats {
        Stats(trackCount: 5, totalTime: "1 hour", approximateTotalSize: "1 GB", artistCount: 2, albumCount: 2, albumArtistCount: 2)
    }
    
    public func streamURL(for item: Item) throws -> URL {
        URL(string: "http://test.local")!
    }
    
    public func getPlaylists() async throws -> [Playlist] {
        Playlist.preview(20)
    }
    
    public func getPlaylist(for id: Int) async throws -> Playlist {
        .preview
    }
    
    public func createPlaylist(name: String, description: String?, items: [Item]?) async throws -> Playlist {
        .preview
    }
    
    public func delete(_ playlist: Playlist) async throws {
        
    }
    
    public func add(_ items: [Item], to playlist: Playlist) async throws -> [PlaylistEntry] {
        [.preview]
    }
    
    public func uploadArtwork(_ imageData: Data, for playlist: FinchKit.Playlist) async throws -> Playlist {
        .preview
    }
    
    public func delete(_ entry: PlaylistEntry, from playlist: Playlist) async throws {
        
    }
    
    public func update(_ item: Item, artist: String, title: String) async throws -> Item {
        .preview
    }
    
    public func update(_ album: Album, artist: String, title: String, type: String, artworkPath: String?) async throws -> Album {
        .preview
    }
    
    public func delete(_ item: Item) async throws {
        
    }
    
    public func artworkURL(for playlist: FinchKit.Playlist) -> URL? {
        nil
    }
    
    public func removeArtwork(for playlist: FinchKit.Playlist) async throws -> Playlist {
        .preview
    }
    
    public func thumbnailURL(for discogsArtistId: Int?) -> URL? {
        nil
    }
    
    
    
    // MARK: - Private Functions
    
    private func getRandomArtwork() -> URL? {
        guard
            let path = Bundle.module.resourcePath,
            let items = try? FileManager.default.contentsOfDirectory(atPath: path) else { return nil }
        
        let images = items.filter{ $0.hasPrefix("album") }.map{ ($0.split(separator: ".")[0], $0.split(separator: ".")[1]) }
        
        if let image = images.randomElement() {
            return Bundle.module.url(forResource: String(image.0), withExtension: String(image.1))
        }
        
        return nil
    }
}
