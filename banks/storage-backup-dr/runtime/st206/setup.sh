#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/chat.conf
# Production configuration: chat.conf (samba-share-block-chat-smb | st206)
# Track: storage-backup-dr | Environment: production
[chat]
  LEGACY_DRIFT_ST206
  read only = no
  valid users = @chat
# End of managed configuration (st206)
EOF
