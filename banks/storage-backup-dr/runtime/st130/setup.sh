#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/arch.exports
# Production configuration (arch.exports | storage-backup-dr/st130)
LEGACY_DRIFT_ST130 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st130)
EOF
