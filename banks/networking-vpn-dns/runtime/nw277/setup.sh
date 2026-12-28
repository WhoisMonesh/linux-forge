#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/jade.nft
# Security policy rules (jade.nft | nw277)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW277 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw277)
EOF
