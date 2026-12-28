#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/drift.nft
# Security policy rules (drift.nft | nw261)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW261 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw261)
EOF
