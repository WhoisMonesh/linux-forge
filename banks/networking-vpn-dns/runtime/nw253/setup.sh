#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/carbon.nft
# Security policy rules (carbon.nft | nw253)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW253 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw253)
EOF
