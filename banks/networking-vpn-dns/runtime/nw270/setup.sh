#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/fusion.nft
# Security policy rules (fusion.nft | nw270)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW270 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw270)
EOF
