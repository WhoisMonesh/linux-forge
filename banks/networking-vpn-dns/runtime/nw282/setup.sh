#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/lattice.nft
# Security policy rules (lattice.nft | nw282)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW282 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw282)
EOF
