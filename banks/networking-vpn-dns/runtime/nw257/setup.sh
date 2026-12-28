#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/cobalt.nft
# Security policy rules (cobalt.nft | nw257)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW257 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw257)
EOF
