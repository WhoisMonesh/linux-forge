#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/origin.nft
# Security policy rules (origin.nft | nw298)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW298 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw298)
EOF
