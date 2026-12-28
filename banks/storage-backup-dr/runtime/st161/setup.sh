#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/fin.exports
# Production configuration (fin.exports | storage-backup-dr/st161)
LEGACY_DRIFT_ST161 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st161)
EOF
