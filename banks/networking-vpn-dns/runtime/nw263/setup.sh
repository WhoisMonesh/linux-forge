#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/edge.nft
# Security policy rules (edge.nft | nw263)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW263 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw263)
EOF
