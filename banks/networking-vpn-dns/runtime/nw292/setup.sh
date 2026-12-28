#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/nimbus.nft
# Security policy rules (nimbus.nft | nw292)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW292 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw292)
EOF
