#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/kiosk.exports
# Production configuration (kiosk.exports | storage-backup-dr/st181)
LEGACY_DRIFT_ST181 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st181)
EOF
