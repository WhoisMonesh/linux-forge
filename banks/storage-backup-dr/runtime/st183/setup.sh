#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/mail.exports
# Production configuration (mail.exports | storage-backup-dr/st183)
LEGACY_DRIFT_ST183 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st183)
EOF
