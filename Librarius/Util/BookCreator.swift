import Foundation
import QuickLookThumbnailing
import CoreGraphics

func createBook(for url: URL, of size: CGSize, scale: CGFloat, with tags: [Tag] = []) async throws -> Book {
    let request = QLThumbnailGenerator.Request(fileAt: url, size: size, scale: scale, representationTypes: .thumbnail)

    let representation = try await QLThumbnailGenerator.shared.generateBestRepresentation(for: request)

    let book = Book(url: url, imageData: representation.nsImage.tiffRepresentation!)
    for tag in tags {
        book.addTag(tag)
    }

    return book
}
