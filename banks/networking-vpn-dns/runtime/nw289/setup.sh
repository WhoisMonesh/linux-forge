#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/mesh.nft
# Security policy rules (mesh.nft | nw289)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW289 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw289)
EOF
