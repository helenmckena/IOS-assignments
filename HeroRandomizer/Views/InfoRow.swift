import SwiftUI

// MARK: - InfoRow
/// Displays a label-value pair for hero attributes.
struct InfoRow: View {
    let label: String
    let value: String?

    var body: some View {
        if let value, !value.isEmpty, value != "-" {
            HStack(alignment: .top, spacing: 8) {
                Text(label)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.secondary)
                    .frame(width: 110, alignment: .leading)
                Text(value)
                    .font(.caption)
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.leading)
                Spacer()
            }
            .padding(.vertical, 2)
            Divider()
        }
    }
}
