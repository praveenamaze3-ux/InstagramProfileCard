//
//  ProfileHearderView.swift
//  InstagramStyle
//
//  Created by Praveen V on 16/06/26.
//

import SwiftUI

// MARK: - App Entry

@main
struct InstagramProfileApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

// MARK: - ContentView

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    ProfileHeaderView()
                    Divider()
                    PostGridView()
                }
            }
            .navigationTitle("pravnn.44")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Image(systemName: "lock.fill")
                        .font(.subheadline)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 16) {
                        Image(systemName: "plus.app")
                        Image(systemName: "line.3.horizontal")
                    }
                }
            }
        }
    }
}

// MARK: - Profile Header

struct ProfileHeaderView: View {

    @State private var isFollowing = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            // Row 1: Avatar + Stats
            HStack(spacing: 20) {

                // Avatar
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .frame(width: 86, height: 86)
                    .foregroundColor(.indigo)
                    .padding(3)
                    .overlay(
                        Circle()
                            .stroke(
                                LinearGradient(
                                    colors: [.orange, .pink, .purple],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 3
                            )
                    )

                // Stats
                HStack(spacing: 0) {
                    StatCell(count: "94", label: "Posts")
                    StatCell(count: "100", label: "Followers")
                    StatCell(count: "104", label: "Following")
                }
            }
            .padding(.horizontal)
            .padding(.top, 12)

            // Row 2: Name + Bio
            VStack(alignment: .leading, spacing: 4) {
                Text("praveen")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Text("My Personal Account")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text("A Memory DashBoard")
                    .font(.subheadline)

                HStack(spacing: 4) {
                    Image(systemName: "link")
                        .font(.footnote)
                        .foregroundColor(.blue)
                    Text("vsco.praveenamaze.com")
                        .font(.subheadline)
                        .foregroundColor(.blue)
                }
            }
            .padding(.horizontal)

            // Row 3: Action Buttons
            HStack(spacing: 8) {
                Button(action: { isFollowing.toggle() }) {
                    Text(isFollowing ? "Following" : "Follow")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(isFollowing ? .primary : .white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 7)
                        .background(isFollowing ? Color(.systemGray5) : Color.blue)
                        .cornerRadius(8)
                }

                Button(action: {}) {
                    Text("Message")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 7)
                        .background(Color(.systemGray5))
                        .cornerRadius(8)
                }

                Button(action: {}) {
                    Image(systemName: "person.badge.plus")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .padding(.vertical, 7)
                        .padding(.horizontal, 10)
                        .background(Color(.systemGray5))
                        .cornerRadius(8)
                }
            }
            .padding(.horizontal)

            // Row 4: Highlights
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    ForEach(highlights, id: \.label) { item in
                        HighlightCell(icon: item.icon, label: item.label)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 8)
            }
        }
    }
}

// MARK: - Stat Cell

struct StatCell: View {
    let count: String
    let label: String

    var body: some View {
        VStack(spacing: 2) {
            Text(count)
                .font(.subheadline)
                .fontWeight(.semibold)
            Text(label)
                .font(.caption)
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Highlight Cell

struct HighlightCell: View {
    let icon: String
    let label: String

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 36, height: 36)
                .foregroundColor(.gray)
                .padding(14)
                .overlay(
                    Circle()
                        .stroke(Color(.systemGray4), lineWidth: 1.5)
                )

            Text(label)
                .font(.caption)
                .foregroundColor(.primary)
        }
    }
}

// MARK: - Post Grid

struct PostGridView: View {
    let columns = [
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2)
    ]

    let colors: [Color] = [
        .indigo, .teal, .orange, .pink, .purple,
        .blue, .green, .red, .cyan, .yellow, .mint, .brown
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 2) {
            ForEach(0..<12, id: \.self) { i in
                Rectangle()
                    .fill(colors[i % colors.count].opacity(0.4))
                    .aspectRatio(1, contentMode: .fit)
                    .overlay(
                        Image(systemName: "photo")
                            .foregroundColor(colors[i % colors.count])
                            .font(.title2)
                    )
            }
        }
    }
}

// MARK: - Highlight Data

struct Highlight {
    let icon: String
    let label: String
}

let highlights: [Highlight] = [
    Highlight(icon: "star.fill",      label: "Featured"),
    Highlight(icon: "briefcase.fill", label: "Work"),
    Highlight(icon: "airplane",       label: "Travel"),
    Highlight(icon: "camera.fill",    label: "Shots"),
    Highlight(icon: "heart.fill",     label: "Faves"),
]

// MARK: - Preview

#Preview {
    ContentView()
}
