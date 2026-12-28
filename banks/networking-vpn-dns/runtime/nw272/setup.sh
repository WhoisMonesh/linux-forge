#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/granite.nft
# Security policy rules (granite.nft | nw272)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW272 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw272)
EOF
