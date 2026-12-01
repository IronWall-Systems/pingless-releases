#!/usr/bin/env bash
#
# install-relay.sh — One-line installer for the PingLess Relay Server.
#
# Turns any fresh Debian/Ubuntu 64-bit VPS into a PingLess Relay node:
#   curl -sSL https://raw.githubusercontent.com/<OWNER>/pingless-releases/main/install-relay.sh | sudo bash
#
# What it does:
#   * Verifies root + Debian/Ubuntu x86_64
#   * Downloads the latest pingless-relay-linux-amd64 to /usr/local/bin/pingless-relay
#   * Applies kernel tuning (ip_forward, tcp_bbr, UDP buffers)
#   * Configures persistent iptables NAT/MASQUERADE + firewall rules
#   * Creates and starts pingless-relay.service (Restart=always, LimitNOFILE=65535)
#   * Prints a clean active status summary
#
set -euo pipefail

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------
RELAY_BIN="pingless-relay-linux-amd64"
RELAY_PATH="/usr/local/bin/pingless-relay"
RELAY_USER="root"
RELAY_GROUP="root"
RELAY_DIR="/etc/pingless-relay"
RELAY_SERVICE="/etc/systemd/system/pingless-relay.service"
SYSCTL_CONF="/etc/sysctl.d/99-pingless-relay.conf"
IPTABLES_CONF="/etc/iptables/rules.v4"
TOKEN_FILE="${RELAY_DIR}/relay.token"
DEV_IF="tun1"
DNS_PORT="44354"
STUN_PORT="3478"

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------
log()  { printf '\n[install-relay] %s\n' "$*"; }
err()  { printf '[install-relay] ERROR: %s\n' "$*" >&2; exit 1; }
ok()   { printf '[install-relay] ✔ %s\n' "$*"; }

need_root() {
    if [ "$(id -u)" -ne 0 ]; then
        err "This script must be run as root (use sudo)."
    fi
}

need_debian_ubuntu_x86_64() {
    local os arch
    os="$(. /etc/os-release 2>/dev/null && echo "${ID:-}")"
    arch="$(uname -m)"
    case "${os}" in
        ubuntu|debian) ;;
        *) err "Unsupported OS: ${os} (Debian/Ubuntu required)." ;;
    esac
    case "${arch}" in
        x86_64) ;;
        *) err "Unsupported architecture: ${arch} (x86_64 required)." ;;
    esac
    ok "Platform confirmed: ${os} ${arch}"
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
main() {
    need_root
    need_debian_ubuntu_x86_64

    # --- Resolve the latest release asset URL -------------------------------
    log "Resolving latest PingLess relay release..."
    RELEASES_API="https://api.github.com/repos/${GITHUB_OWNER:-IronWall-Systems}/pingless-releases/releases/latest"
    ASSET_URL="$(curl -sSL "${RELEASES_API}" | grep -o "https://github.com/${GITHUB_OWNER:-IronWall-Systems}/pingless-releases/releases/download/[^\" ]*${RELAY_BIN}[^\" ]*" | head -1)"
    if [ -z "${ASSET_URL}" ]; then
        err "Could not locate ${RELAY_BIN} in the latest GitHub release. Set GITHUB_OWNER env var if needed."
    fi
    ok "Found release asset: ${ASSET_URL}"

    # --- Download binary ----------------------------------------------------
    log "Downloading ${RELAY_BIN}..."
    curl -sSL -o "/tmp/${RELAY_BIN}" "${ASSET_URL}"
    install -m 0755 -o root -g root "/tmp/${RELAY_BIN}" "${RELAY_PATH}"
    rm -f "/tmp/${RELAY_BIN}"
    ok "Installed ${RELAY_PATH}"

    # --- Create unprivileged service user -----------------------------------
    if ! id "${RELAY_USER}" >/dev/null 2>&1; then
        useradd --system --no-create-home --shell /usr/sbin/nologin "${RELAY_USER}"
    fi
    ok "Service user ${RELAY_USER} ready"

    # --- Config directory + token ------------------------------------------
    mkdir -p "${RELAY_DIR}"
    if [ ! -f "${TOKEN_FILE}" ]; then
        TOKEN="$(head -c 32 /dev/urandom | base64 | tr -d '=+/' | cut -c1-32)"
        printf '%s\n' "${TOKEN}" > "${TOKEN_FILE}"
        chmod 600 "${TOKEN_FILE}"
    fi
    TOKEN="$(cat "${TOKEN_FILE}")"
    ok "Relay token stored at ${TOKEN_FILE}"

    # --- Kernel tuning ------------------------------------------------------
    cat > "${SYSCTL_CONF}" <<SYSCTL_EOF
# PingLess Relay kernel tuning
net.ipv4.ip_forward=1
net.ipv4.conf.all.forwarding=1
net.core.rmem_max=16777216
net.core.wmem_max=16777216
net.ipv4.udp_mem_min=131072
net.ipv4.udp_mem=262144 524288 1048576
net.ipv4.tcp_congestion_control=bbr
net.core.default_qdisc=fq
SYSCTL_EOF
    sysctl -p "${SYSCTL_CONF}" >/dev/null 2>&1 || true
    ok "Kernel tuning applied (${SYSCTL_CONF})"

    # --- Persistent iptables + firewall ------------------------------------
    if command -v iptables-save >/dev/null 2>&1; then
        mkdir -p /etc/iptables 2>/dev/null || true
        iptables -t nat -A POSTROUTING -o "$(ip -o -4 route show to default | awk '{print $5}')" -j MASQUERADE 2>/dev/null || true
        iptables -A FORWARD -i "${DEV_IF}" -j ACCEPT 2>/dev/null || true
        iptables -A FORWARD -o "${DEV_IF}" -j ACCEPT 2>/dev/null || true
        iptables -A INPUT -p udp --dport "${STUN_PORT}" -j ACCEPT 2>/dev/null || true
        iptables -A INPUT -p udp --dport "${DNS_PORT}" -j ACCEPT 2>/dev/null || true
        iptables-save > "${IPTABLES_CONF}" 2>/dev/null || true
        ok "iptables NAT/MASQUERADE + firewall rules configured"
    fi

    # --- systemd service ----------------------------------------------------
    cat > "${RELAY_SERVICE}" <<SERVICE_EOF
[Unit]
Description=PingLess Relay Server
After=network.target
Wants=network.target

[Service]
Type=simple
User=${RELAY_USER}
Group=${RELAY_GROUP}
ExecStart=${RELAY_PATH} --dev ${DEV_IF} --port ${DNS_PORT} --stun-port ${STUN_PORT} --token ${TOKEN} --stats 30
Restart=always
RestartSec=5
LimitNOFILE=65535
NoNewPrivileges=true

[Install]
WantedBy=multi-user.target
SERVICE_EOF
    systemctl daemon-reload
    systemctl enable --now pingless-relay.service
    ok "Service installed and started (pingless-relay.service)"

    # --- Status summary -----------------------------------------------------
    log "==================== PingLess Relay ===================="
    systemctl is-active pingless-relay.service >/dev/null 2>&1 && \
        printf '  Status:    \033[32mACTIVE\033[0m\n' || \
        printf '  Status:    \033[31mINACTIVE\033[0m\n'
    systemctl is-enabled pingless-relay.service >/dev/null 2>&1 && \
        printf '  Enabled:   \033[32mYES\033[0m\n' || \
        printf '  Enabled:   \033[31mNO\033[0m\n'
    printf '  Binary:    %s\n' "${RELAY_PATH}"
    printf '  Token:     %s (keep secret)\n' "${TOKEN}"
    printf '  TUN dev:   %s\n' "${DEV_IF}"
    printf '  Listen:    UDP/${DNS_PORT} + UDP/${STUN_PORT}\n'
    printf '  Logs:      journalctl -u pingless-relay -f\n'
    log "========================================================"
}

main "$@"
