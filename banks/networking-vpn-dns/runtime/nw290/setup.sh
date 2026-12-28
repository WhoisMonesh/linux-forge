#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/meteor.nft
# Security policy rules (meteor.nft | nw290)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW290 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw290)
EOF
