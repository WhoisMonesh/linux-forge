#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/apex.nft
# Security policy rules (apex.nft | nw249)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW249 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw249)
EOF
