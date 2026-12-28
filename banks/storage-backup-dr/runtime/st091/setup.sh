#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/dns.conf
# Production configuration: dns.conf (mdadm-raid-array-config-dns- | st091)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST091 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st091)
EOF
