#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/beacon.nft
# Security policy rules (beacon.nft | nw251)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW251 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw251)
EOF
