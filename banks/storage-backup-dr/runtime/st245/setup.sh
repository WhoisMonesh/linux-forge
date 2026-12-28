#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/mail.conf
# Production configuration: mail.conf (samba-share-block-mail-smb | st245)
# Track: storage-backup-dr | Environment: production
[mail]
  LEGACY_DRIFT_ST245
  read only = no
  valid users = @mail
# End of managed configuration (st245)
EOF
