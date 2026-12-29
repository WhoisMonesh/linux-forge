#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/dns.conf
# Production configuration: dns.conf (samba-share-block-dns-smb | st215)
# Track: storage-backup-dr | Environment: production
[dns]
  old_backup_dataset
  read only = no
  valid users = @dns
# End of managed configuration (st215)
EOF
