#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/cart.exports
# Production configuration (cart.exports | storage-backup-dr/st141)
LEGACY_DRIFT_ST141 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st141)
EOF
