import SwiftUI

struct ContentView: View {
    @State private var isGalleryPresented = false

    var body: some View {
        VStack(spacing: 24) {
            NekosiaImageView()
                .frame(height: 400)

            HStack(spacing: 24) {
                Spacer()

                ForEach(SortColor.allCases) { sortColor in
                    NekosiaButton(
                        color: sortColor.color,
                        colorName: sortColor.title
                    )
                }

                Spacer()
            }
            .frame(height: 50)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(
                colors: [.pink, .black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
        
        .overlay(alignment: .top) {
            HStack(spacing: 8) {
                Text("Neko")
                Image(systemName: "heart.fill")
                    .foregroundStyle(.black)
                Text("Sort")
            }
            .font(.system(size: 48))
            .foregroundStyle(.white)
        }
        .overlay(alignment: .bottom) {
            HStack {
                Spacer()
                Button {
                    isGalleryPresented = true
                } label: {
                    Text("Gallery")
                        .foregroundStyle(.black)
                        .frame(width: 80, height: 50)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
            .padding()
        }
        .fullScreenCover(isPresented: $isGalleryPresented) {
            Gallery()
        }
    }
}

#Preview {
    ContentView()
}
