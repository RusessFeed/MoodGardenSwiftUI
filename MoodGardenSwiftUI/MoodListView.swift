import SwiftUI

struct MoodListView: View {
    @ObservedObject var store: MoodStore
    @State private var selectedMood: Mood = .good
    @State private var note = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {
                summaryCard
                addCard

                if store.sortedEntries.isEmpty {
                    ContentUnavailableView(
                        "Пока нет записей",
                        systemImage: "leaf",
                        description: Text("Добавьте первое настроение, чтобы начать дневник.")
                    )
                } else {
                    List {
                        ForEach(store.sortedEntries) { entry in
                            MoodRow(entry: entry)
                        }
                        .onDelete(perform: store.delete)
                    }
                    .listStyle(.plain)
                }
            }
            .padding(.horizontal)
            .navigationTitle("Mood Garden")
        }
    }

    private var summaryCard: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text("Среднее за неделю")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text(store.weeklyAverage == 0 ? "—" : String(format: "%.1f / 5", store.weeklyAverage))
                    .font(.largeTitle.bold())
            }

            Spacer()

            Text("🌿")
                .font(.system(size: 48))
        }
        .padding()
        .background(.green.opacity(0.12), in: RoundedRectangle(cornerRadius: 22))
    }

    private var addCard: some View {
        VStack(spacing: 12) {
            Picker("Настроение", selection: $selectedMood) {
                ForEach(Mood.allCases) { mood in
                    Text("\(mood.emoji) \(mood.title)").tag(mood)
                }
            }
            .pickerStyle(.menu)

            TextField("Короткая заметка", text: $note)
                .textFieldStyle(.roundedBorder)

            Button {
                store.add(mood: selectedMood, note: note)
                note = ""
                selectedMood = .good
            } label: {
                Label("Добавить запись", systemImage: "plus.circle.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .background(.background, in: RoundedRectangle(cornerRadius: 22))
        .shadow(color: .black.opacity(0.08), radius: 10, y: 4)
    }
}

private struct MoodRow: View {
    let entry: MoodEntry

    var body: some View {
        HStack(spacing: 14) {
            Text(entry.mood.emoji)
                .font(.largeTitle)

            VStack(alignment: .leading, spacing: 5) {
                Text(entry.mood.title)
                    .font(.headline)
                if entry.note.isEmpty == false {
                    Text(entry.note)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            Text(entry.date, style: .date)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 6)
    }
}
