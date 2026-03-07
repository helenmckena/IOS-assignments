import SwiftUI

// MARK: - PowerstatRow
/// Displays a single powerstat with a label and animated progress bar.
struct PowerstatRow: View {
    let label: String
    let value: Int?
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(label)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(value ?? 0)")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundStyle(color)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(color.opacity(0.15))
                        .frame(height: 8)
                    RoundedRectangle(cornerRadius: 4)
                        .fill(color)
                        .frame(width: geo.size.width * CGFloat(value ?? 0) / 100.0, height: 8)
                        .animation(.easeInOut(duration: 0.6), value: value)
                }
            }
            .frame(height: 8)
        }
    }
}
