import SwiftUI

struct PrivilegedAccessControl: View {
    enum Context: Equatable {
        case onboarding
        case settings
    }

    @ObservedObject var store: AppStore
    let context: Context
    var onDismiss: (() -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 7) {
                Image(systemName: statusSymbolName)
                    .foregroundStyle(statusColor)

                Text(title)
                    .font(.system(size: 13, weight: .semibold))

                Spacer(minLength: 8)

                if store.privilegedControlStatus.isEnabled {
                    Label("Enabled", systemImage: "checkmark.circle.fill")
                        .font(.system(size: 11.5, weight: .medium))
                        .foregroundStyle(QuenchPalette.saved)
                }
            }

            Text(detail)
                .font(.system(size: 11.5))
                .foregroundStyle(detailColor)
                .fixedSize(horizontal: false, vertical: true)

            if actionTitle != nil || context == .onboarding || showsRemoveAction {
                HStack(spacing: 8) {
                    if let actionTitle {
                        Button {
                            Task {
                                _ = await store.requestPrivilegedControl()
                            }
                        } label: {
                            if store.isRequestingPrivilegedControl {
                                HStack(spacing: 5) {
                                    ProgressView()
                                        .controlSize(.small)
                                    Text("Requesting…")
                                }
                            } else {
                                Text(actionTitle)
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.small)
                        .disabled(store.isRequestingPrivilegedControl)
                    }

                    if showsRemoveAction {
                        Button {
                            Task {
                                _ = await store.removePrivilegedControl()
                            }
                        } label: {
                            if store.isRequestingPrivilegedControl {
                                HStack(spacing: 5) {
                                    ProgressView()
                                        .controlSize(.small)
                                    Text("Removing…")
                                }
                            } else {
                                Text("Remove Administrator Access")
                            }
                        }
                        .buttonStyle(.bordered)
                        .controlSize(.small)
                        .disabled(store.isRequestingPrivilegedControl)
                        .help(
                            "Unregisters Quench's helper. Rules that need administrator "
                                + "access stop applying until you enable it again."
                        )
                    }

                    if context == .onboarding {
                        Button("Not Now") {
                            onDismiss?()
                        }
                        .buttonStyle(.bordered)
                        .controlSize(.small)
                        .disabled(store.isRequestingPrivilegedControl)
                    }

                    Spacer(minLength: 0)
                }
            }
        }
        .accessibilityElement(children: .contain)
    }

    private var title: String {
        context == .onboarding ? "Finish Quench Setup" : "Administrator Access"
    }

    private var actionTitle: String? {
        store.privilegedControlStatus.actionTitle
    }

    /// Removal lives in Settings only; onboarding never shows an enabled helper.
    private var showsRemoveAction: Bool {
        context == .settings && store.privilegedControlStatus.isRegistered
    }

    private var detail: String {
        switch store.privilegedControlStatus {
        case .notRegistered:
            "Install Quench’s helper to lower CPU priority and manage supported apps "
                + "that require administrator access."
        case .requiresApproval, .helperUnavailable, .unavailable:
            store.privilegedControlStatus.message
                ?? "Administrator access is not available."
        case .enabled:
            "Quench can lower CPU priority and manage supported apps that require "
                + "administrator access."
        }
    }

    private var statusSymbolName: String {
        switch store.privilegedControlStatus {
        case .enabled:
            "checkmark.shield.fill"
        case .helperUnavailable, .unavailable:
            "exclamationmark.shield.fill"
        case .notRegistered, .requiresApproval:
            "lock.shield"
        }
    }

    private var statusColor: Color {
        switch store.privilegedControlStatus {
        case .enabled:
            QuenchPalette.saved
        case .requiresApproval:
            QuenchPalette.waiting
        case .helperUnavailable, .unavailable:
            QuenchPalette.stopped
        case .notRegistered:
            QuenchPalette.accent
        }
    }

    private var detailColor: Color {
        switch store.privilegedControlStatus {
        case .helperUnavailable, .unavailable:
            QuenchPalette.stopped
        case .notRegistered, .requiresApproval, .enabled:
            QuenchPalette.secondaryText
        }
    }
}
