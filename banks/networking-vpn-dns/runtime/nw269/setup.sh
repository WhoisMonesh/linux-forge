#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/frost.nft
# Security policy rules (frost.nft | nw269)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW269 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw269)
EOF
