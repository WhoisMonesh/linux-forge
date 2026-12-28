#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/auto.exports
# Production configuration (auto.exports | storage-backup-dr/st132)
LEGACY_DRIFT_ST132 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st132)
EOF
