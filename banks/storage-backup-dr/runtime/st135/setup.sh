#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/bill.exports
# Production configuration (bill.exports | storage-backup-dr/st135)
LEGACY_DRIFT_ST135 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st135)
EOF
