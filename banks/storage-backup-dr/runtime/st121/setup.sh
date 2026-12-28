#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/mail.conf
# Production configuration: mail.conf (mdadm-raid-array-config-mail | st121)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST121 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st121)
EOF
