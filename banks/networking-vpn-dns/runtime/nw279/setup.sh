#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/kernel.nft
# Security policy rules (kernel.nft | nw279)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW279 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw279)
EOF
