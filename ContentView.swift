
import SwiftUI
import UIKit

struct ContentView: View {
    @State private var selectedTab = 0

    private let purple = Color(
        red: 0.55,
        green: 0.30,
        blue: 0.95
    )

    var body: some View {
        ZStack {
            Color(red: 0.045, green: 0.035, blue: 0.075)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                header

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 22) {
                        deviceCard
                        jailbreakCard
                        componentCard
                    }
                    .padding()
                }

                bottomBar
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Dylib")
                    .font(.system(size: 32, weight: .bold))

                Text("iOS Device Utility")
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "bolt.fill")
                .font(.system(size: 23))
                .foregroundColor(purple)
                .padding(13)
                .background(purple.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 15))
        }
        .padding()
    }

    private var deviceCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionTitle("DEVICE INFORMATION")

            infoRow("Device", UIDevice.current.model)

            infoRow(
                "iOS Version",
                UIDevice.current.systemVersion
            )

            infoRow("Architecture", "arm64")
        }
        .cardStyle()
    }

    private var jailbreakCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionTitle("JAILBREAK")

            HStack(spacing: 12) {
                Image(systemName: "lock.shield")
                    .font(.system(size: 30))
                    .foregroundColor(purple)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Component unavailable")
                        .font(.headline)

                    Text("Waiting for the Dylib component release")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }

            Text("The jailbreak component has not been integrated.")
                .font(.footnote)
                .foregroundColor(.gray)
        }
        .cardStyle()
    }

    private var componentCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("COMPONENT STATUS")

            statusRow("Application", "Loaded")
            statusRow("Jailbreak component", "Not integrated")
            statusRow("Device information", "Available")
        }
        .cardStyle()
    }

    private var bottomBar: some View {
        HStack {
            tabItem("house.fill", title: "Home", index: 0)
            Spacer()
            tabItem("gearshape.fill", title: "Settings", index: 1)
        }
        .padding(.horizontal, 40)
        .padding(.vertical, 15)
        .background(Color.white.opacity(0.04))
    }

    private func tabItem(
        _ icon: String,
        title: String,
        index: Int
    ) -> some View {
        Button {
            selectedTab = index
        } label: {
            VStack(spacing: 5) {
                Image(systemName: icon)
                Text(title).font(.caption)
            }
            .foregroundColor(selectedTab == index ? purple : .gray)
        }
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.caption.bold())
            .tracking(1.2)
            .foregroundColor(purple)
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).foregroundColor(.gray)
            Spacer()
            Text(value).foregroundColor(.white)
        }
        .font(.subheadline)
    }

    private func statusRow(_ title: String, _ status: String) -> some View {
        HStack {
            Text(title).foregroundColor(.white)
            Spacer()
            Text(status)
                .font(.caption)
                .foregroundColor(.gray)
        }
    }
}

extension View {
    func cardStyle() -> some View {
        self
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white.opacity(0.055))
            .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

#Preview {
    ContentView()
}
