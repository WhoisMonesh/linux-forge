#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/ing.exports
# Production configuration (ing.exports | storage-backup-dr/st177)
LEGACY_DRIFT_ST177 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st177)
EOF
