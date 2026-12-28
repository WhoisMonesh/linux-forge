#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/fiber.nft
# Security policy rules (fiber.nft | nw266)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_NW266 {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw266)
EOF
