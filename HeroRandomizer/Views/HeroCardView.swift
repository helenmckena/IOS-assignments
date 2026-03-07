import SwiftUI

// MARK: - HeroCardView
/// Displays a hero's full profile card including image, name, powerstats, and attributes.
struct HeroCardView: View {
    let hero: Hero

    var alignmentColor: Color {
        switch hero.biography.alignment {
        case "good":  return .blue
        case "bad":   return .red
        default:      return .purple
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {

                // MARK: Hero Image + Name Header
                ZStack(alignment: .bottom) {
                    AsyncImage(url: URL(string: hero.images.lg ?? "")) { phase in
                        switch phase {
                        case .empty:
                            ZStack {
                                Color.gray.opacity(0.2)
                                ProgressView()
                            }
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                        case .failure:
                            ZStack {
                                Color.gray.opacity(0.2)
                                Image(systemName: "person.fill")
                                    .font(.system(size: 60))
                                    .foregroundStyle(.secondary)
                            }
                        @unknown default:
                            EmptyView()
                        }
                    }
                    .frame(height: 340)
                    .clipped()

                    // Gradient overlay
                    LinearGradient(
                        colors: [.clear, .black.opacity(0.75)],
                        startPoint: .center,
                        endPoint: .bottom
                    )

                    VStack(alignment: .leading, spacing: 4) {
                        if let publisher = hero.biography.publisher {
                            Text(publisher.uppercased())
                                .font(.caption2)
                                .fontWeight(.bold)
                                .foregroundStyle(.white.opacity(0.7))
                                .tracking(2)
                        }
                        Text(hero.name)
                            .font(.largeTitle)
                            .fontWeight(.heavy)
                            .foregroundStyle(.white)
                        if let fullName = hero.biography.fullName, !fullName.isEmpty {
                            Text(fullName)
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.8))
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                VStack(spacing: 16) {

                    // MARK: Alignment Badge
                    if let alignment = hero.biography.alignment {
                        HStack {
                            Image(systemName: alignment == "good" ? "shield.fill" : alignment == "bad" ? "flame.fill" : "questionmark.circle.fill")
                            Text(alignment.capitalized)
                                .fontWeight(.semibold)
                        }
                        .font(.subheadline)
                        .foregroundStyle(alignmentColor)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 6)
                        .background(alignmentColor.opacity(0.12), in: Capsule())
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.top, 4)
                    }

                    // MARK: Powerstats Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("POWERSTATS")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundStyle(.secondary)
                            .tracking(2)

                        let stats = hero.powerstats
                        PowerstatRow(label: "Intelligence", value: stats.intelligence, color: .blue)
                        PowerstatRow(label: "Strength",     value: stats.strength,     color: .red)
                        PowerstatRow(label: "Speed",        value: stats.speed,        color: .green)
                        PowerstatRow(label: "Durability",   value: stats.durability,   color: .orange)
                        PowerstatRow(label: "Power",        value: stats.power,        color: .purple)
                        PowerstatRow(label: "Combat",       value: stats.combat,       color: .pink)
                    }
                    .padding()
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))

                    // MARK: Appearance Section
                    VStack(alignment: .leading, spacing: 4) {
                        Text("APPEARANCE")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundStyle(.secondary)
                            .tracking(2)
                            .padding(.bottom, 4)

                        let a = hero.appearance
                        InfoRow(label: "Gender",     value: a.gender)
                        InfoRow(label: "Race",       value: a.race)
                        InfoRow(label: "Height",     value: a.height?.first)
                        InfoRow(label: "Weight",     value: a.weight?.first)
                        InfoRow(label: "Eye Color",  value: a.eyeColor)
                        InfoRow(label: "Hair Color", value: a.hairColor)
                    }
                    .padding()
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))

                    // MARK: Biography Section
                    VStack(alignment: .leading, spacing: 4) {
                        Text("BIOGRAPHY")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundStyle(.secondary)
                            .tracking(2)
                            .padding(.bottom, 4)

                        let b = hero.biography
                        InfoRow(label: "Place of Birth",    value: b.placeOfBirth)
                        InfoRow(label: "First Appearance",  value: b.firstAppearance)
                        InfoRow(label: "Aliases",           value: b.aliases?.joined(separator: ", "))
                        InfoRow(label: "Group Affiliation", value: hero.connections.groupAffiliation)
                        InfoRow(label: "Occupation",        value: hero.work.occupation)
                    }
                    .padding()
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
                }
                .padding()
            }
        }
    }
}
