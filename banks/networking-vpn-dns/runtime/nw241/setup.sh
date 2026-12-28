#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/alpha.nft
# Security policy rules (alpha.nft | nw241)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW241 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw241)
EOF
