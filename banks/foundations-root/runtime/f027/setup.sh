#!/usr/bin/env bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/backup-mgr
# Production configuration (backup-mgr | foundations-root/f027)
LEGACY_SUDO_RULE_f027
# End managed section (f027)
EOF
chmod 0644 /etc/sudoers.d/backup-mgr
