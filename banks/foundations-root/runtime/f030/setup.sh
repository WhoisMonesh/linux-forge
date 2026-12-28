#!/usr/bin/env bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/storage-op
# Production configuration (storage-op | foundations-root/f030)
LEGACY_SUDO_RULE_f030
# End managed section (f030)
EOF
chmod 0644 /etc/sudoers.d/storage-op
