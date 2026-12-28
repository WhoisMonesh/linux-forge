#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/form.conf
# Production configuration: form.conf (samba-share-block-form-smb | st226)
# Track: storage-backup-dr | Environment: production
[form]
  LEGACY_DRIFT_ST226
  read only = no
  valid users = @form
# End of managed configuration (st226)
EOF
