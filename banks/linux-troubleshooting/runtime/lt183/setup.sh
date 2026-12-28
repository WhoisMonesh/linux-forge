#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-mail.conf
# Data mount for mail
UUID=bad-mail /mnt/mail ext4 invalid_opt 0 0
EOF
