import SwiftUI

struct Gallery: View {
    @Environment(\.dismiss) private var dismiss
    @State private var nekosia = Nekosia.shared
    @State private var selectedColors: Set<String> = []
    @State private var searchText = ""
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    private var filteredImages: [SortedImage] {
        nekosia.sortedImages.filter { image in
            (selectedColors.isEmpty || selectedColors.contains(image.colorName))
                && (searchText.isEmpty
                    || image.colorName.localizedCaseInsensitiveContains(searchText))
        }
    }

    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 8) {
                Text("Neko")
                Image(systemName: "heart.fill").foregroundStyle(.black)
                Text("Gallery")
            }
            .font(.system(size: 40)).foregroundStyle(.white)

            HStack(spacing: 24) {
                ForEach(SortColor.allCases) { color in
                    Button {
                        selectedColors.formSymmetricDifference([color.title])
                    } label: {
                        Circle().fill(color.color).frame(width: 44, height: 44)
                            .overlay {
                                if selectedColors.contains(color.title) {
                                    Circle().fill(.black).frame(width: 20, height: 20)
                                }
                            }
                    }
                    .buttonStyle(.plain)
                }
            }

            TextField("Search by color", text: $searchText).textFieldStyle(.roundedBorder)

            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(filteredImages) { image in
                        AsyncImage(url: image.url) { loadedImage in
                            loadedImage.resizable().scaledToFit()
                                .frame(maxWidth: .infinity).frame(height: 160).background(.black)
                        } placeholder: {
                            ProgressView().frame(maxWidth: .infinity).frame(height: 160)
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .strokeBorder(colorForName(image.colorName), lineWidth: 5)
                        }
                    }
                }
                .padding(.top)
            }
            .frame(height: 500)

            Button("Sort") { dismiss() }
                .foregroundStyle(.black)
                .frame(width: 80, height: 50)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            LinearGradient(colors: [.pink, .black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
        }
    }

    private func colorForName(_ name: String) -> Color {
        switch name {
        case "Green": .green
        case "Yellow": .yellow
        case "Red": .red
        default: .gray
        }
    }
}
