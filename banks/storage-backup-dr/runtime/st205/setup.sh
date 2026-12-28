#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cert.conf
# Production configuration: cert.conf (samba-share-block-cert-smb | st205)
# Track: storage-backup-dr | Environment: production
[cert]
  LEGACY_DRIFT_ST205
  read only = no
  valid users = @cert
# End of managed configuration (st205)
EOF
