#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/falcon.nft
# Security policy rules (falcon.nft | nw265)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW265 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw265)
EOF
