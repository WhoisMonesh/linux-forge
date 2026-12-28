#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-evt.conf
# Data mount for evt
UUID=bad-evt /mnt/evt ext4 invalid_opt 0 0
EOF
