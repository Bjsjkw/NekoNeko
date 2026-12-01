import SwiftUI
import Observation
enum SortColor: String, CaseIterable, Identifiable {
    case green, yellow, red
    var id: Self { self }
    var title: String { rawValue.capitalized }
    var color: Color {
        switch self {
        case .green: .green
        case .yellow: .yellow
        case .red: .red
        }
    }
}
enum GalleryColorFilter: String, CaseIterable, Identifiable {
    case all, green, yellow, red
    var id: Self { self }
    var title: String { rawValue.capitalized }
}

struct SortedImage: Identifiable {
    let id = UUID(); let url: URL; let colorName: String
}

struct NekosiaImageView: View {
    @State private var nekosia = Nekosia.shared
    var body: some View {
        Group {
            if nekosia.hasLoadedImage {
                AsyncImage(url: nekosia.url) { phase in
                    if let image = phase.image {
                        image.resizable().scaledToFit().frame(height: 400)
                    }
                }
            } else {
                ProgressView().tint(.white)
            }
        }
        .task { if !nekosia.hasLoadedImage { await nekosia.load() } }
    }
}

struct NekosiaButton: View {
    let color: Color; let colorName: String
    var body: some View {
        Button {
            Task { await Nekosia.shared.sortCurrentImage(colorName: colorName) }
        } label: {
            Circle().fill(color)
                .overlay { Circle().strokeBorder(.black, lineWidth: 2) }
                .frame(width: 50, height: 50)
        }
        .buttonStyle(.plain)
    }
}

@MainActor
@Observable
final class Nekosia {
    static let shared = Nekosia()
    var url = URL(fileURLWithPath: "/")
    var hasLoadedImage = false
    var sortedImages: [SortedImage] = []

    func load() async {
        url = try! await NekosiaService.fetchImage()
        hasLoadedImage = true
    }

    func sortCurrentImage(colorName: String) async {
        if hasLoadedImage { sortedImages.append(SortedImage(url: url, colorName: colorName)) }
        await load()
    }
}
private final class NekosiaService {
    private static let sessionID: String = {
        if let savedID = UserDefaults.standard.string(forKey: "NekosiaSessionID") { return savedID }
        let newID = UUID().uuidString
        UserDefaults.standard.set(newID, forKey: "NekosiaSessionID")
        return newID
    }()

    static func fetchImage() async throws -> URL {
        var request = URLComponents(string: "https://api.nekosia.cat/api/v1/images/catgirl")!
        request.queryItems = [URLQueryItem(name: "session", value: "id"), URLQueryItem(name: "id", value: sessionID), URLQueryItem(name: "count", value: "1")]
        let (data, _) = try await URLSession.shared.data(from: request.url!)
        let response = try JSONDecoder().decode(Response.self, from: data)
        return URL(string: response.image.compressed.url)!
    }

    private struct Response: Codable {
        let image: ImageData
        struct ImageData: Codable {
            let compressed: CompressedData
            struct CompressedData: Codable { let url: String }
        }
    }
}
